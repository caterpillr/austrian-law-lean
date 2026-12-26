import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Berg- und Schiführergesetz: Genehmigung und Verlässlichkeit (§ 4 Abs 2, § 5 Abs 2, 3, § 8 Abs 3)

Fassung: RIS, Landesrecht Kärnten, K-BSFG, Gesetzesnummer 10000263, Fassung vom 22. Dezember 2026 (Abruf). Dokumentnummern:
§ 4 `LKT40016768`, § 5 `LKT40016769`, § 8 `LKT12004809`, § 10 `LKT40016772`, § 41 `LKT40019653`. § 10 (Ende und Entziehung der
Genehmigung) und § 41 (Strafen bis 720 Euro, im Wiederholungsfall teils bis 2 200 Euro) stehen in `KtnBSFG.Befugnis`.

## Geltungsbeginn

Die Antworten gelten für Entscheidungstage ab dem 9. August 2022; davor nicht erfasst. §§ 4 und 5 in der verwendeten
Fassung (LGBl Nr 69/2022, kundgemacht am 8. August 2022) gelten ab diesem Tag. § 5 Abs 3 enthielt bis zum 8. August 2022 nur die
Vorlage einer Strafregisterbescheinigung; die Regel mit der beschränkten Auskunft ist jünger.

## Wortlaut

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
* **§ 8 Abs 3:** „Erfüllt der Bewerber die persönlichen Voraussetzungen, hat die Bezirksverwaltungsbehörde die Genehmigung zu erteilen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Im RIS (Suche bei Lvwg und Vwgh, Rechtssätze und Entscheidungstexte, gelesen am 22. 12. 2026) wurde zum Kärntner Berg- und
Schiführergesetz keine Entscheidung zu §§ 4 und 5 gefunden. VwGH 25. 11. 2025, Ra 2023/04/0268
(ECLI:AT:VWGH:2025:RA2023040268.L00), erwähnt die Anerkennung eines Bergsportführers in einem datenschutzrechtlichen Verfahren.
Bei Justiz ergibt die Volltextsuche nach ‚Berg- und Schiführergesetz‘ und Kärnten (23. 12. 2026) keinen Treffer. Kein Rechtssatz in diesem Modul.

## Befunde

Die Sätze folgen großteils unmittelbar aus den Definitionen (ausgewiesen): Sie halten die Modellregel an ihren Grenzen fest und sind
keine Entdeckung.

* **Wortlautfrage ohne eigenen Rechtssatz (nicht als Spannung geführt):** § 5 Abs 2 sagt für lit a und lit b „jedenfalls dann nicht
  gegeben“, wenn die Verurteilung „noch nicht getilgt ist“, ohne Ausnahme für die beschränkte Auskunft. § 5 Abs 3 sagt, wann jemand wegen
  einer Verurteilung nach lit a oder wegen Sittlichkeit nicht als verlässlich gilt, und nimmt dabei die beschränkt auskunftsfähige
  Verurteilung aus; dass eine solche Person verlässlich wäre, sagt er nicht. Abs 3 in der heutigen Gestalt ist jünger als Abs 2
  (seit 9. August 2022). Liest man ihn als jüngere Regel, die diese Ausnahme auch auf Abs 2 erstreckt, ist Abs 2 hier nicht anzuwenden,
  sonst gilt `nein`. Das Modell lässt den Fall
  offen (`verlaesslichkeit_beschraenkt_offen`), außer die Wertung verneint die Verlässlichkeit ohnehin
  (`lesartfall_wertung_nein`).
* **Gewinnsucht schließt bei nicht getilgter Verurteilung aus, auch bei beschränkter Auskunft (`gewinnsucht_nein`,
  `gewinnsucht_allgemein`):** Abs 3 nennt die Gewinnsucht nicht; Abs 2 lit b schon.
* **Anspruch auf die Genehmigung (`zuErteilen`, `genehmigung_ja_nur_wenn`):** § 4 Abs 2 sagt „darf nur erteilt werden, wenn“, § 8 Abs 3
  „hat [...] zu erteilen“. `ja` heißt: Die Genehmigung ist zu erteilen; `nein`: sie darf nicht erteilt werden. Annahme: Die ‚persönlichen
  Voraussetzungen‘ des § 8 Abs 3 sind die des § 4 Abs 2.
* **Feststehende Voraussetzungen vor der Verlässlichkeit (`ktn_fehlt_merkmal_allgemein`):** Fehlen Sprache, Volljährigkeit, Eignung oder
  Befähigung, ist das Ergebnis `nein`, auch bei offener Verlässlichkeit.

## Nicht modelliert

* §§ 1 bis 3 samt § 1a (Berechtigung, Gesellschaften, Ausnahmen, Anerkennung): ob eine Tätigkeit genehmigungspflichtig ist,
  wird nicht geprüft.
* Der Nachweis der Verlässlichkeit durch die Strafregisterbescheinigung, nicht älter als drei Monate (§ 5 Abs 3 Satz 3), und die
  Nachweise von Unionsbürgern (§ 5 Abs 3 Satz 4 und 5). Das Modell nimmt die Tatsachen aus der Eingabe.
* Die Entscheidung, welche Handlungen unter „Gewinnsucht“ oder „gegen die öffentliche Sittlichkeit“ fallen: die Eingabe setzt sie als
  Tatsache voraus.
* § 4 Abs 1 (Genehmigungspflicht), § 8 Abs 1 (Antrag und Belege).
* Alter der Nachweise (§§ 5, 6), Ende und Entziehung (§ 10), Aussetzen (§ 11), Fortbildung, Bergsteigerschulen und Strafen stehen in
  `KtnBSFG.Befugnis`.
* Die Genehmigung der Schluchtenführer (§ 21 Abs 3 verweist für Verlässlichkeit und Eignung auf die §§ 5 und 6) ist nicht eigens modelliert;
  Berechtigung und Prüfungskommission stehen in `KtnBSFG.Wanderfuehrer`.
* Die Übergangs- und Schlussbestimmungen (Anlage): Berechtigungen aus früherem Recht gelten weiter, etwa nach der Bergführerordnung
  Autorisierte als Berg- und Schiführer (LGBl Nr 55/1982, Anlage Art V) und Schluchtenführer mit Berufspraxis (LGBl Nr 60/2001). Das Modell
  prüft nur neue Anträge.
  Materialien nicht gelesen.
* Die Verlässlichkeit nach § 5 Abs 1 (Persönlichkeit lässt Verantwortungsbewusstsein erwarten) ist eine Wertung des Aufrufers
  (`Antrag.verlaesslichSonst`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 2, § 5 Abs 2, 3, § 8 Abs 3 Kärntner Berg- und Schiführergesetz | `verlaesslichkeit_beschraenkt_offen`, `gewinnsucht_mit_beschraenkt_nein`, `gewinnsucht_allgemein`, `sprache_allgemein`, `genehmigung_ja_nur_wenn`

namespace AustrianLawLean.KtnBSFG.Bergfuehrer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab diesem Tag gelten §§ 4 und 5 in der verwendeten Fassung LGBl Nr 69/2022 (kundgemacht am 8. August 2022). -/
def geltungsbeginn : Datum := ⟨2022, 8, 9⟩

/-- Die einzige Stelle, an der der Geltungsbeginn wirkt: Für einen Sachverhalt vor `geltungsbeginn` gibt es keine Antwort. -/
def geltend {α : Type} (tag : Datum) (antwort : α) : Option α :=
  if Datum.le geltungsbeginn tag then some antwort else none

/-- Tatsachen und Wertung eines Antrags auf Genehmigung nach § 4 Abs 2 und § 5. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Antrag where
  /-- Tag der Entscheidung über den Antrag; vor dem Geltungsbeginn gibt es keine Antwort. -/
  pruefung : Datum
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
  if abs2Ausschluss a then
    (if lesartBeschraenkt a then (if a.verlaesslichSonst = .nein then .nein else .offen) else Wertung.nein)
  else a.verlaesslichSonst

/-- Ist die Genehmigung zu erteilen (§ 4 Abs 2, § 8 Abs 3)? `ja`: ja, sie ist zu erteilen; `nein`: eine Voraussetzung des § 4 Abs 2
fehlt, sie darf nicht erteilt werden; `offen`: die Verlässlichkeit ist offen. -/
def zuErteilen (a : Antrag) : Option Wertung :=
  geltend a.pruefung <|
    if !a.sprache || !a.volljaehrigEntscheidungsfaehig || !a.koerperlichGeeignet || !a.fachlichBefaehigt then Wertung.nein
    else verlaesslichkeit a

/-- Ein Beispiel-Antrag, bei dem alle Merkmale feststehen und die Verlässlichkeit bejaht ist. -/
def beispielAntrag : Antrag :=
  { pruefung := ⟨2026, 6, 1⟩
    sprache := true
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
theorem beispiel_genehmigung_ja : zuErteilen beispielAntrag = some .ja := by rfl

/-- Gewinnsucht ohne Tilgung schließt aus, auch bei beschränkter Auskunft: `nein`, nicht offen. -/
theorem gewinnsucht_nein :
    zuErteilen { beispielAntrag with gewinnsucht := true, beschraenkt := true, verlaesslichSonst := .offen } = some Wertung.nein := by rfl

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
theorem sprache_allgemein (a : Antrag) (hg : Datum.le geltungsbeginn a.pruefung = true) (h : a.sprache = false) :
    zuErteilen a = some Wertung.nein := by
  unfold zuErteilen geltend
  simp [h, hg]

example : verlaesslichkeit { beispielAntrag with gewinnsucht := true } = Wertung.nein :=
  gewinnsucht_allgemein _ rfl rfl

example : zuErteilen { beispielAntrag with sprache := false } = some Wertung.nein :=
  sprache_allgemein _ (by decide) rfl

/-- Verneint die Wertung die Verlässlichkeit, ist auch im Lesartfall das Ergebnis `nein` (beide Lesarten stimmen überein). -/
theorem lesartfall_wertung_nein :
    verlaesslichkeit { beispielAntrag with vorsaetzlichSchwer := true, beschraenkt := true, verlaesslichSonst := .nein } = Wertung.nein := by
  decide

/-- Getilgt: kein Ausschluss; Sittlichkeit ohne Tilgung und ohne beschränkte Auskunft: `nein`. -/
example : verlaesslichkeit { beispielAntrag with vorsaetzlichSchwer := true, getilgt := true } = .ja ∧
    verlaesslichkeit { beispielAntrag with sittlichkeit := true } = .nein := by decide

/-- Allsatz zu § 4 Abs 2 lit a, b, d und e: fehlt eines dieser Merkmale, ist das Ergebnis `nein`. -/
theorem ktn_fehlt_merkmal_allgemein (a : Antrag) (hg : Datum.le geltungsbeginn a.pruefung = true)
    (h : a.sprache = false ∨ a.volljaehrigEntscheidungsfaehig = false ∨ a.koerperlichGeeignet = false ∨ a.fachlichBefaehigt = false) :
    zuErteilen a = some Wertung.nein := by
  unfold zuErteilen geltend
  rcases h with h | h | h | h <;> simp [h, hg]

example : zuErteilen { beispielAntrag with koerperlichGeeignet := false } = some Wertung.nein :=
  ktn_fehlt_merkmal_allgemein _ (by decide) (Or.inr (Or.inr (Or.inl rfl)))

/-- Ein fehlendes Merkmal ergibt `nein`, auch wenn die Verlässlichkeit offen ist: ohne Sprachkenntnisse. -/
theorem fehlt_ein_merkmal_nein :
    zuErteilen { beispielAntrag with sprache := false, verlaesslichSonst := .offen } = some Wertung.nein := by rfl

/-- Geltungsbeginn, beide Seiten. -/
theorem ktn_bsfg_geltungsbeginn_grenze :
    zuErteilen { beispielAntrag with pruefung := ⟨2022, 8, 8⟩ } = none ∧
    zuErteilen { beispielAntrag with pruefung := ⟨2022, 8, 9⟩ } = some .ja := by decide

/-- `ja` nur ab dem Geltungsbeginn und wenn Sprache, Volljährigkeit, Eignung und Befähigung feststehen und kein Ausschluss nach Abs 2
    greift. -/
theorem genehmigung_ja_nur_wenn (a : Antrag) (h : zuErteilen a = some .ja) :
    Datum.le geltungsbeginn a.pruefung = true ∧ a.sprache = true ∧ a.volljaehrigEntscheidungsfaehig = true ∧
      a.koerperlichGeeignet = true ∧ a.fachlichBefaehigt = true ∧ abs2Ausschluss a = false := by
  unfold zuErteilen geltend verlaesslichkeit at h
  split at h
  · rename_i hg
    refine ⟨hg, ?_⟩
    injection h with h
    split at h
    · cases h
    · split at h
      · split at h
        · split at h <;> cases h
        · cases h
      · simp_all
  · cases h

example : abs2Ausschluss beispielAntrag = false :=
  (genehmigung_ja_nur_wenn _ beispiel_genehmigung_ja).2.2.2.2.2

end AustrianLawLean.KtnBSFG.Bergfuehrer
