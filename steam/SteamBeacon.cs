// SteamBeacon.cs — Steam-equivalent van de Roblox clone-beacon.
//
// Voorbeeld voor Unity met Steamworks.NET (https://steamworks.github.io/).
// Vereist de Steamworks SDK + Steamworks.NET (of pas het aan voor Facepunch.
// Steamworks). Dit is een VOORBEELD, geen kant-en-klare build.
//
// Idee: controleer dat we onder de OFFICIËLE Steam App ID draaien en dat de
// speler de game bezit; zo niet, meld het aan je report-server (server/).
//
// ⚠️ VERPLICHT invullen: officialAppId én reportUrl. Niet ingevuld = beacon
//   doet niets (fail-safe); in de Editor krijg je een harde foutmelding.
//
// Eerlijke grens: client-side checks en Steam-DRM zijn te patchen. Dit is een
// drempel, geen slot. Houd beslissende logica serverside.

using System.Collections;
using System.Text;
using UnityEngine;
using UnityEngine.Networking;
using Steamworks;

public class SteamBeacon : MonoBehaviour
{
    [Header("VERPLICHT invullen")]
    public uint officialAppId = 0;   // jouw Steam App ID (0 = niet ingevuld)
    public string reportUrl = "";    // jouw endpoint ("" = niet melden)

    [Header("Gedrag")]
    public bool disableInForeignBuild = true;

    public bool IsConfigured => officialAppId != 0;

    void Start()
    {
        if (!IsConfigured)
        {
#if UNITY_EDITOR
            // In de Editor: hard stoppen zodat je dit tijdens het testen niet mist.
            Debug.LogError("[steam-beacon] officialAppId is niet ingevuld. Vul je Steam App ID (en reportUrl) in.");
#else
            // Live: fail-safe — nooit de echte game blokkeren door vergeten config.
            Debug.LogWarning("[steam-beacon] niet geconfigureerd — beacon uitgeschakeld (fail-safe).");
#endif
            return;
        }

        if (!SteamManager.Initialized)
        {
            Debug.LogWarning("[steam-beacon] Steam niet geinitialiseerd; check overgeslagen.");
            return;
        }

        bool officialBuild = SteamUtils.GetAppID().m_AppId == officialAppId;
        bool ownsApp = SteamApps.BIsSubscribedApp(new AppId_t(officialAppId));

        if (!officialBuild || !ownsApp)
        {
            StartCoroutine(ReportClone(ownsApp));
            if (disableInForeignBuild)
            {
                Debug.LogWarning("[steam-beacon] Niet-officiele build of geen eigendom; eigen logica niet gestart.");
                enabled = false;
            }
        }
    }

    IEnumerator ReportClone(bool ownsApp)
    {
        if (string.IsNullOrEmpty(reportUrl)) yield break;

        string json = "{"
            + "\"source\":\"steam\","
            + "\"runningAppId\":" + SteamUtils.GetAppID().m_AppId + ","
            + "\"officialAppId\":" + officialAppId + ","
            + "\"owns\":" + (ownsApp ? "true" : "false")
            + "}";

        using (var req = new UnityWebRequest(reportUrl, "POST"))
        {
            req.uploadHandler = new UploadHandlerRaw(Encoding.UTF8.GetBytes(json));
            req.downloadHandler = new DownloadHandlerBuffer();
            req.SetRequestHeader("Content-Type", "application/json");
            yield return req.SendWebRequest();
            // Fouten bewust negeren: een mislukte melding mag de game nooit breken.
        }
    }
}
