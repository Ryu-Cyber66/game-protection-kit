// SteamBeacon.cpp — Unreal/C++ variant van de Steam build-/eigendomscheck.
//
// Voorbeeld met de Steamworks SDK + Unreal's HTTP-module. Vereist de Steamworks
// SDK in je project (bijv. via Online Subsystem Steam, of de SDK direct). Dit is
// een VOORBEELD, geen kant-en-klare module.
//
// Idee: controleer dat we onder de OFFICIELE Steam App ID draaien en dat de
// speler de game bezit; zo niet, meld aan je report-server (../server/).
//
// VERPLICHT invullen: OfficialAppId en ReportUrl. Niet ingevuld = fail-safe
// (beacon doet niets; in de Editor een foutmelding).
//
// Eerlijke grens: client-checks en Steam-DRM zijn te patchen — drempel, geen
// slot. Houd beslissende logica serverside.

#include "steam/steam_api.h"
#include "HttpModule.h"
#include "Interfaces/IHttpRequest.h"

// --- Config: VERPLICHT invullen ---
static const uint32 OfficialAppId = 0;          // jouw Steam App ID (0 = niet ingevuld)
static const FString ReportUrl = TEXT("");      // jouw endpoint ("" = niet melden)
static const bool bDisableInForeignBuild = true;

static void ReportClone(bool bOwns)
{
    if (ReportUrl.IsEmpty())
    {
        return; // geen endpoint ingesteld
    }

    const FString Json = FString::Printf(
        TEXT("{\"source\":\"steam\",\"runningAppId\":%u,\"officialAppId\":%u,\"owns\":%s}"),
        SteamUtils()->GetAppID(), OfficialAppId, bOwns ? TEXT("true") : TEXT("false"));

    TSharedRef<IHttpRequest, ESPMode::ThreadSafe> Req = FHttpModule::Get().CreateRequest();
    Req->SetURL(ReportUrl);
    Req->SetVerb(TEXT("POST"));
    Req->SetHeader(TEXT("Content-Type"), TEXT("application/json"));
    Req->SetContentAsString(Json);
    Req->ProcessRequest(); // fouten bewust genegeerd: mag de game nooit breken
}

// Roep dit aan bij startup. Return true = game mag starten.
bool VerifySteamPlace()
{
    if (OfficialAppId == 0)
    {
#if WITH_EDITOR
        // In de Editor: luid falen zodat je dit tijdens het testen niet mist.
        UE_LOG(LogTemp, Error, TEXT("[steam-beacon] OfficialAppId is niet ingevuld. Vul je Steam App ID (en ReportUrl) in."));
#else
        // Live: fail-safe — nooit de echte game blokkeren door vergeten config.
        UE_LOG(LogTemp, Warning, TEXT("[steam-beacon] niet geconfigureerd - uitgeschakeld (fail-safe)."));
#endif
        return true;
    }

    if (!SteamAPI_IsSteamRunning() || SteamUtils() == nullptr || SteamApps() == nullptr)
    {
        UE_LOG(LogTemp, Warning, TEXT("[steam-beacon] Steam niet beschikbaar; check overgeslagen."));
        return true;
    }

    const bool bOfficial = SteamUtils()->GetAppID() == OfficialAppId;
    const bool bOwns = SteamApps()->BIsSubscribedApp(OfficialAppId);

    if (!bOfficial || !bOwns)
    {
        ReportClone(bOwns);
        if (bDisableInForeignBuild)
        {
            UE_LOG(LogTemp, Warning, TEXT("[steam-beacon] Niet-officiele build of geen eigendom; eigen logica niet gestart."));
            return false;
        }
    }
    return true;
}
