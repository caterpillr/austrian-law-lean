import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Berg- und Schiführergesetz: Genehmigung und Verlässlichkeit (§ 4 Abs 2, § 5 Abs 2, 3)

Fassung: RIS, Landesrecht Kärnten, K-BSFG, Gesetzesnummer 10000263, Fassung vom 22. Dezember 2026 (Abruf). Dokumentnummern:
§ 4 `LKT40016768`, § 5 `LKT40016769`.

* **§ 4 Abs 2:** „Eine Genehmigung im Sinne des Abs. 1 darf nur erteilt werden, wenn die betreffende Person a) über die aus Gründen der
  Sicherheit erforderlichen Kenntnisse der deutschen Sprache verfügt; b) volljährig und entscheidungsfähig, c) verläßlich, d) körperlich und
  gesundheitlich geeignet und e) fachlich befähigt ist.“
* **§ 5 Abs 2:** „Die erforderliche Verläßlichkeit ist jedenfalls dann nicht gegeben, wenn der Antragsteller a) wegen einer vorsätzlichen,
  mit mehr als einjährigen Freiheitsstrafe bedrohten Handlung oder b) wegen einer aus Gewinnsucht begangenen oder gegen die öffentliche
  Sittlichkeit verstoßenden sonstigen strafbaren Handlung von einem ordentlichen Gericht rechtskräftig verurteilt wurde und die Verurteilung
  noch nicht getilgt ist.“
* **§ 5 Abs 3:** „Als verlässlich gilt eine Person nicht, wenn sie wegen einer vorsätzlichen, mit mehr als einjähriger Freiheitsstrafe
  bedrohten Handlung oder wegen einer strafbaren Handlung gegen die Sittlichkeit von einem ordentlichen Gericht verurteilt worden ist und
  diese Verurteilung weder getilgt worden ist noch der beschränkten Auskunft nach dem Tilgungsgesetz 1972 oder vergleichbaren Vorschriften
  eines anderen Staates unterliegt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Im RIS (Suche bei Lvwg und Vwgh, Rechtssätze und Entscheidungstexte, gelesen am 22. 12. 2026) wurde zum Kärntner Berg- und
Schiführergesetz keine Entscheidung zu §§ 4 und 5 gefunden. VwGH 25. 11. 2025, Ra 2023/04/0268
(ECLI:AT:VWGH:2025:RA2023040268.L00), erwähnt die Anerkennung eines Bergsportführers in einem datenschutzrechtlichen Verfahren.
Bei Justiz wurde nach diesem Gesetz nicht gesucht. Kein Rechtssatz in diesem Modul.

## Befunde

* **Wortlautfrage ohne eigenen Rechtssatz (nicht als Spannung geführt):** § 5 Abs 2 sagt für lit a und lit b „jedenfalls dann nicht
  gegeben“, wenn die Verurteilung „noch nicht getilgt ist“, ohne Ausnahme für die beschränkte Auskunft. § 5 Abs 3 nimmt für lit a und
  Sittlichkeit die beschränkte Auskunft aus dem Ausschluss aus. Für eine nicht getilgte, aber beschränkt auskunftsfähige Verurteilung nach
  lit a oder wegen Sittlichkeit ergäbe Abs 2 `nein`, Abs 3 nimmt diesen Fall gerade heraus. Das Modell lässt ihn offen
  (`verlaesslichkeit_beschraenkt_offen`) und entscheidet die Frage nicht. Der Wortlaut lässt beide Lesarten zu; die offene ist die
  einzige, die keine der beiden Vorschriften übergeht.
* **Gewinnsucht schließt bei nicht getilgter Verurteilung aus, auch bei beschränkter Auskunft (`gewinnsucht_nein`,
  `gewinnsucht_allgemein`):** Abs 3 nennt die Gewinnsucht nicht; Abs 2 lit b schon. Die Ausnahme für die beschränkte Auskunft gilt daher
  für Gewinnsucht nicht, auch nicht zusammen mit lit a oder Sittlichkeit.
* **Erteilung nur bei feststehenden Merkmalen (`genehmigung_ja_nur_wenn`):** Der Wortlaut nennt die Merkmale „darf nur erteilt werden,
  wenn“, nicht die Pflicht zur Erteilung. Ob die Verlässlichkeit `ja` ist, entscheidet die Wertung `verlaesslichSonst`. Dass bei Erfüllung
  zu erteilen ist, ist eine Lesart, kein Befund.
* **Feststehende Voraussetzungen vor der Verlässlichkeit (`fehlt_ein_merkmal_nein`):** Die Genehmigung ist `nein`, wenn Sprache, Volljährigkeit,
  Eignung oder Befähigung fehlen, auch bei offener Verlässlichkeit.
* **Erteilung nur bei feststehenden Merkmalen (`genehmigung_ja_nur_wenn`):** `ja` setzt Sprache, Volljährigkeit, Eignung und Befähigung
  voraus und, dass kein Ausschluss nach Abs 2 greift. Ob die Verlässlichkeit `ja` ist, entscheidet die Wertung `verlaesslichSonst`.

## Nicht modelliert

* Der Nachweis der Verlässlichkeit durch die Strafregisterbescheinigung, nicht älter als drei Monate (§ 5 Abs 3 Satz 3), und die
  Nachweise von Unionsbürgern (§ 5 Abs 3 Satz 4 und 5). Das Modell nimmt die Tatsachen aus der Eingabe.
* Die Entscheidung, welche Handlungen unter „Gewinnsucht“ oder „gegen die öffentliche Sittlichkeit“ fallen: die Eingabe setzt sie als
  Tatsache voraus.
* § 4 Abs 1 (Genehmigungspflicht), § 4 Abs 3 bis 5 (Verfahren, Gesellschaften nach § 1a), § 6 (körperliche und gesundheitliche Eignung).
* Die Schluchtenführer (§ 21 Abs 2 bis 3 verweist auf die §§ 5 und 6 entsprechend) sind nicht modelliert.
* Die Übergangs- und Schlussbestimmungen und Materialien: nicht gelesen.
* Die Verlässlichkeit nach § 5 Abs 1 (Persönlichkeit lässt Verantwortungsbewusstsein erwarten) ist eine Wertung des Aufrufers
  (`Antrag.verlaesslichSonst`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 2, § 5 Abs 2, 3 Kärntner Berg- und Schiführergesetz | `verlaesslichkeit_beschraenkt_offen`, `gewinnsucht_mit_beschraenkt_nein`, `gewinnsucht_allgemein`, `sprache_allgemein`, `genehmigung_ja_nur_wenn`

namespace AustrianLawLean.KtnBSFG.Bergfuehrer

open AustrianLawLean.Grundlagen.Wertung

/-- Tatsachen und Wertung eines Antrags auf Genehmigung nach § 4 Abs 2 und § 5. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Antrag where
  /-- § 4 Abs 2 lit a: Kenntnisse der deutschen Sprache aus Gründen der Sicherheit (Tatsache). -/
  sprache : Bool
  /-- § 4 Abs 2 lit b: volljährig und entscheidungsfähig (Tatsache). -/
  volljaehrigEntscheidungsfaehig : Bool
  /-- § 4 Abs 2 lit d: körperlich und gesundheitlich geeignet (Tatsache). -/
  koerperlichGeeignet : Bool
  /-- § 4 Abs 2 lit e: fachlich befähigt (Tatsache). -/
  fachlichBefaehigt : Bool
  /-- § 5 Abs 2 lit a und § 5 Abs 3: verurteilt wegen einer vorsätzlichen Handlung mit mehr als einjähriger Strafdrohung (Tatsache).
      Lesart: Abs 2 verlangt eine rechtskräftige Verurteilung, Abs 3 nur „verurteilt“; das Feld nimmt die Rechtskraft für beide an. -/
  vorsaetzlichSchwer : Bool
  /-- § 5 Abs 2 lit b: rechtskräftig verurteilt wegen einer aus Gewinnsucht begangenen Handlung (Tatsache; nur Abs 2). -/
  gewinnsucht : Bool
  /-- § 5 Abs 2 lit b und § 5 Abs 3: verurteilt wegen einer Handlung gegen die (öffentliche) Sittlichkeit (Tatsache). Dieselbe
      Lesart wie bei `vorsaetzlichSchwer` (Rechtskraft). -/
  sittlichkeit : Bool
  /-- Die Verurteilung ist getilgt (Tatsache). -/
  getilgt : Bool
  /-- Die Verurteilung unterliegt der beschränkten Auskunft nach dem Tilgungsgesetz 1972 oder vergleichbaren Vorschriften (Tatsache). -/
  beschraenkt : Bool
  /-- § 4 Abs 2 lit c, Verlässlichkeit nach § 5 Abs 1, soweit § 5 Abs 2 und 3 nichts Gegenteiliges sagen. Wertung des Aufrufers. -/
  verlaesslichSonst : Wertung

/-- § 5 Abs 2 („jedenfalls dann nicht gegeben“): eine Verurteilung nach lit a, nach lit b (Gewinnsucht oder Sittlichkeit) ist nicht getilgt. -/
def abs2Ausschluss (a : Antrag) : Bool :=
  (a.vorsaetzlichSchwer || a.gewinnsucht || a.sittlichkeit) && !a.getilgt

/-- Lesartenfall: eine nicht getilgte Verurteilung nach lit a oder wegen Sittlichkeit, die beschränkt auskunftsfähig ist, ohne
    Gewinnsucht. Abs 2 und Abs 3 gehen hier auseinander (Wortlautfrage, siehe Befunde). Gewinnsucht bleibt ausgeschlossen. -/
def lesartBeschraenkt (a : Antrag) : Bool :=
  (a.vorsaetzlichSchwer || a.sittlichkeit) && !a.getilgt && a.beschraenkt && !a.gewinnsucht

/-- Verlässlichkeit: ein feststehender Ausschluss nach Abs 2 ergibt `nein`, im Lesartenfall `offen`; sonst gilt die Wertung. -/
def verlaesslichkeit (a : Antrag) : Wertung :=
  if abs2Ausschluss a then (if lesartBeschraenkt a then Wertung.offen else Wertung.nein) else a.verlaesslichSonst

/-- Genehmigung nach § 4 Abs 2: `ja` nur, wenn Sprache, Volljährigkeit, Eignung und Befähigung feststehen und die Verlässlichkeit bejaht ist. -/
def genehmigung (a : Antrag) : Wertung :=
  if !a.sprache || !a.volljaehrigEntscheidungsfaehig || !a.koerperlichGeeignet || !a.fachlichBefaehigt then Wertung.nein
  else verlaesslichkeit a

/-- Ein Beispiel-Antrag, bei dem alle Merkmale feststehen und die Verlässlichkeit bejaht ist. -/
def beispielAntrag : Antrag :=
  { sprache := true
    volljaehrigEntscheidungsfaehig := true
    koerperlichGeeignet := true
    fachlichBefaehigt := true
    vorsaetzlichSchwer := false
    gewinnsucht := false
    sittlichkeit := false
    getilgt := false
    beschraenkt := false
    verlaesslichSonst := .ja }

/-- Das Beispiel erreicht den Ausgang `ja`. -/
theorem beispiel_genehmigung_ja : genehmigung beispielAntrag = .ja := by rfl

/-- Gewinnsucht ohne Tilgung schließt aus, auch bei beschränkter Auskunft: `nein`, nicht offen. -/
theorem gewinnsucht_nein :
    genehmigung { beispielAntrag with gewinnsucht := true, beschraenkt := true, verlaesslichSonst := .offen } = Wertung.nein := by rfl

/-- Wortlautfrage: vorsätzliche Verurteilung, nicht getilgt, beschränkt auskunftsfähig, ergibt `offen` (kein `nein` und kein `ja`). -/
theorem verlaesslichkeit_beschraenkt_offen :
    verlaesslichkeit { beispielAntrag with vorsaetzlichSchwer := true, beschraenkt := true, verlaesslichSonst := .ja } = .offen := by rfl

/-- Eine nicht getilgte, nicht beschränkt auskunftsfähige Verurteilung nach lit a ergibt `nein` (Beispiel). -/
theorem vorsaetzlich_ohne_tilgung_nein :
    verlaesslichkeit { beispielAntrag with vorsaetzlichSchwer := true, verlaesslichSonst := .ja } = Wertung.nein := by rfl

/-- Gewinnsucht schließt aus, auch wenn zugleich eine vorsätzliche Verurteilung beschränkt auskunftsfähig ist: `nein`, nicht offen. -/
theorem gewinnsucht_mit_beschraenkt_nein :
    verlaesslichkeit { beispielAntrag with gewinnsucht := true, vorsaetzlichSchwer := true, beschraenkt := true, verlaesslichSonst := .ja } =
      Wertung.nein := by rfl

/-- Allsatz zu § 5 Abs 2 lit b: eine nicht getilgte Verurteilung wegen Gewinnsucht ergibt `nein` für die Verlässlichkeit, für jeden Antrag. -/
theorem gewinnsucht_allgemein (a : Antrag) (hg : a.gewinnsucht = true) (hn : a.getilgt = false) :
    verlaesslichkeit a = Wertung.nein := by
  unfold verlaesslichkeit
  unfold lesartBeschraenkt
  simp [abs2Ausschluss, hg, hn]

/-- Allsatz zu § 4 Abs 2 lit a: ohne die Sprachkenntnisse ist die Genehmigung `nein`, für jeden Antrag. -/
theorem sprache_allgemein (a : Antrag) (h : a.sprache = false) : genehmigung a = Wertung.nein := by
  unfold genehmigung
  simp [h]

/-- Ein fehlendes Merkmal ergibt `nein`, auch wenn die Verlässlichkeit offen ist: ohne Sprachkenntnisse. -/
theorem fehlt_ein_merkmal_nein :
    genehmigung { beispielAntrag with sprache := false, verlaesslichSonst := .offen } = Wertung.nein := by rfl

/-- Erteilung nur, wenn Sprache, Volljährigkeit, Eignung und Befähigung feststehen und kein Ausschluss nach Abs 2 greift. -/
theorem genehmigung_ja_nur_wenn (a : Antrag) (h : genehmigung a = .ja) :
    a.sprache = true ∧ a.volljaehrigEntscheidungsfaehig = true ∧ a.koerperlichGeeignet = true ∧
      a.fachlichBefaehigt = true ∧ abs2Ausschluss a = false := by
  unfold genehmigung verlaesslichkeit at h
  split at h
  · cases h
  · split at h
    · split at h <;> cases h
    · simp_all

end AustrianLawLean.KtnBSFG.Bergfuehrer
