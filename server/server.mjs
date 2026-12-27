// Engine-agnostische server: vangt clone-meldingen op (van de Roblox-beacon of
// een web/native client) en kan dienen als basis voor autoritatieve game-logica.
// Zero dependencies, Node 18+.
//
// Draaien:  node server/server.mjs
// Test:     curl -s -XPOST localhost:8788/clone-report -d '{"placeId":123,"gameId":456}'
//           curl -s localhost:8788/clones

import { createServer } from "node:http";

const PORT = process.env.PORT || 8788;

// In productie: zet dit in een database en beveilig /clones achter auth.
const cloneReports = [];

function readBody(req, cb) {
  let body = "";
  req.on("data", (c) => {
    body += c;
    if (body.length > 1e4) req.destroy(); // simpele payload-cap
  });
  req.on("end", () => cb(body));
}

const server = createServer((req, res) => {
  const send = (code, obj) => {
    res.writeHead(code, { "content-type": "application/json" });
    res.end(JSON.stringify(obj));
  };

  // Een client/beacon meldt dat jouw code in een vreemde place/host draait.
  if (req.method === "POST" && req.url === "/clone-report") {
    return readBody(req, (body) => {
      let msg;
      try {
        msg = JSON.parse(body || "{}");
      } catch {
        return send(400, { error: "bad_json" });
      }
      const report = {
        placeId: msg.placeId ?? null,
        gameId: msg.gameId ?? null,
        creatorId: msg.creatorId ?? null,
        source: msg.source ?? "unknown",
        // Steam (Unity/Unreal) and Godot beacons send these instead of placeId/gameId.
        runningAppId: msg.runningAppId ?? null,
        officialAppId: msg.officialAppId ?? null,
        owns: typeof msg.owns === "boolean" ? msg.owns : null,
        receivedAt: new Date().toISOString(),
        ip: req.socket.remoteAddress,
      };
      cloneReports.push(report);
      console.log("[clone-report]", report);
      return send(202, { ok: true });
    });
  }

  // Overzicht van gedetecteerde klonen (beveilig dit in productie!).
  if (req.method === "GET" && req.url === "/clones") {
    return send(200, { count: cloneReports.length, reports: cloneReports });
  }

  send(404, { error: "not_found" });
});

server.listen(PORT, () => {
  console.log(`[protection-server] luistert op http://localhost:${PORT}`);
});
