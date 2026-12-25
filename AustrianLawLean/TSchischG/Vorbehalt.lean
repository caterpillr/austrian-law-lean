import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Schischulgesetz 1995: Wer darf Schiunterricht erteilen? (§§ 1 bis 3, § 57 Abs 1 lit a)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 13. Dezember 2026, Gesetz LGBl. Nr. 15/1995, zuletzt geändert durch LGBl. Nr. 22/2026
(Gesetzesnummer 10000183).
Dokumentnummern: § 1 `LTI40029379`, § 2 `LTI40053632`, § 3 `LTI40029381`, § 57 `LTI40043251`.

* **§ 1 Abs 1 und 4 TSchischG:** „Dieses Gesetz gilt, soweit im § 2 nichts anderes bestimmt ist, für a) das erwerbsmäßige Erteilen von
  Schiunterricht und b) das erwerbsmäßige Führen oder Begleiten von Personen auf Schitouren und Abfahrten im freien Schiraum im Rahmen des
  Betriebes von Schischulen.“ „Eine Tätigkeit nach Abs. 1 ist erwerbsmäßig, wenn sie gegen Entgelt oder zur Erzielung eines sonstigen
  wirtschaftlichen Vorteiles, gleichgültig für welche Zwecke dieser bestimmt ist, ausgeübt wird.“
* **§ 2 Abs 1 TSchischG:** „Dieses Gesetz gilt nicht für Tätigkeiten nach § 1 Abs. 1 im Rahmen a) des Dienstes des Bundesheeres und der
  Bundespolizei, b) des Unterrichtes inländischer Schulen im Sinn der Art. 14 und 14a B-VG und ausländischer Schulen, die solchen
  inländischen Schulen vergleichbar sind, c) einer sonstigen von einer Körperschaft des öffentlichen Rechtes innerhalb ihres Aufgabenbereiches
  durchgeführten Ausbildung im Schilaufen, d) des satzungsmäßigen Zweckes inländischer und ausländischer Jugendorganisationen, Sportvereine
  und alpiner Vereine, wenn 1. eine solche Tätigkeit ausschließlich für Mitglieder und ausschließlich durch Mitglieder der betreffenden
  Jugendorganisation oder des betreffenden Vereines ausgeübt wird, 2. weder den Mitgliedern, die eine solche Tätigkeit ausüben, noch der
  betreffenden Jugendorganisation oder dem betreffenden Verein ein den Aufwand übersteigendes Entgelt zukommt, 3. die Mitgliedschaft in der
  betreffenden Jugendorganisation oder dem betreffenden Verein unabhängig von der Teilnahme an einer solchen Tätigkeit besteht und 4. die
  Gründung der betreffenden Jugendorganisation oder des betreffenden Vereines nicht den Zweck verfolgt, den Geltungsbereich dieses Gesetzes zu
  umgehen.“
* **§ 3 Abs 1 und 2 TSchischG:** „Das erwerbsmäßige Erteilen von Schiunterricht ist außer im Fall des Ausflugsverkehrs nach dem 2. Abschnitt nur
  im Rahmen bewilligter Schischulen nach Maßgabe dieses Gesetzes zulässig.“ „Das erwerbsmäßige Führen und Begleiten von Personen auf Schitouren
  und Abfahrten im freien Schiraum ist außer durch Berg- und Schiführer und Berg- und Schiführeranwärter nach dem Tiroler
  Bergsportführergesetz, LGBl. Nr. 7/1998, in der jeweils geltenden Fassung nur im Rahmen bewilligter Schischulen zulässig.“
* **§ 3 Abs 3 TSchischG:** „Die Befugnis der Berg- und Schiführer zum Unterweisen ihrer Gäste in den Fertigkeiten des Schilaufens im Umfang des § 3 Abs. 2 lit. a des Tiroler Bergsportführergesetzes bleibt unberührt.“
* **§ 57 Abs 1 lit a TSchischG:** „Wer a) eine Schischule ohne Bewilligung nach § 5 Abs. 1 betreibt oder sonst eine Tätigkeit als Schilehrer
  ausübt, ohne dazu nach § 3 berechtigt zu sein; das Anbieten der Erteilung von Schiunterricht ist der Ausübung dieser Tätigkeit
  gleichzuhalten, […] begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 3.000,– Euro zu
  bestrafen.“ „(2) Der Versuch ist strafbar.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "Tiroler Schischulgesetz"` bei VfGH, OGH (Justiz) und VwGH (auch mit „§ 3“): jeweils 0 Treffer (13. 12. 2026); beim
Landesverwaltungsgericht Tirol ein Treffer (Dokumentnummer `LVWGT_TI_20190218_LVwG_2018_28_1562_3_00`). Das ist keine Entscheidung eines
Höchstgerichts und keine Entscheidung zu einer Rechtsfrage von grundsätzlicher Bedeutung (die Revision wurde für nicht zulässig erklärt); sie
bindet nur den entschiedenen Fall.

* **LVwG Tirol LVwG-2018/28/1562-3, 18. 2. 2019 (`ECLI:AT:LVWGTI:2019:LVwG.2018.28.1562.3`):** Der Beschwerdeführer betrieb mit einem
  Mitgesellschafter, der Inhaber einer Schischulbewilligung war, in einer Gesellschaft bürgerlichen Rechts eine Schischule (Langlauf) und
  unterwies selbst „selbständig und erwerbsmäßig“; er hatte keine eigene Bewilligung. Das Gericht wies die Beschwerde gegen die Strafe von 300 Euro nach
  § 57 Abs 1 lit a iVm § 5 Abs 1 ab. Aus der Begründung (wörtlich): „Diese Gesellschaft bürgerlichen Rechts gemäß § 1175ff ABGB ist daher auch
  nicht schischulrechtsfähig. Es muss daher jeder Gesellschafter, der eine wirtschaftliche Tätigkeit entfaltet, was beim Beschwerdeführer zum
  vorfallsgegenständlichen Tatzeitraum auch der Fall war, eine eigene Schischulbewilligung innehaben.“ Im Modell: `lvwg_gesbr_gesellschafter`
  als **Anwendung** auf die Eingabe (`imRahmenBewilligterSchischule := false`); dass das Modell die Rechtsfähigkeit der Gesellschaft nicht
  selbst prüft, steht unter „Nicht modelliert“. Das Gericht legte § 5 Abs 2 lit a in der damaligen Fassung („eigenberechtigt“) zugrunde; heute
  lautet die Bestimmung „volljährig und im Hinblick auf den Betrieb einer Schischule entscheidungsfähig“.

Die Abfrage oben war eine Normabfrage. Eine Volltextsuche nach „Schischulgesetz“ beim Landesverwaltungsgericht (14. 12. 2026) ergibt 35 Treffer;
die zehn ersten wurden angesehen. Zwei davon wenden § 57 Abs 1 lit a auf das Anbieten an, beide ebenfalls nur als Anwendung, die Revision jeweils
nicht zulässig:

* **LVwG Tirol LVwG-2019/27/2220-7, 23. 7. 2020 (`ECLI:AT:LVWGTI:2020:LVwG.2019.27.2220.7`)** und **LVwG-2020/48/0554-4, 31. 7. 2020
  (`ECLI:AT:LVWGTI:2020:LVwG.2020.48.0554.4`):** Wer ohne Schischulbewilligung im Internet entgeltliches Langlauf-Gruppentraining anbietet, bietet
  die Erteilung von Schiunterricht an; die Strafen nach § 57 Abs 1 lit a in Verbindung mit § 3 Abs 1 wurden bestätigt (im zweiten Verfahren
  herabgesetzt). Im Modell entspricht das `anbieten_gleich_ausueben` mit `Art.unterricht`; ob ein Training Unterricht im Sinn des § 1 Abs 2 ist,
  bleibt eine Tatsache der Eingabe.

## Befunde

* **Ohne Erwerbsmäßigkeit kein Anwendungsbereich (`unentgeltlich_nicht_erfasst`):** Entgelt und sonstiger wirtschaftlicher Vorteil sind die zwei
  Wege zur Erwerbsmäßigkeit (`erwerbsmaessig`); fehlen beide, ist die Tätigkeit nicht erfasst, einerlei, welche Ausnahmen vorliegen.
* **Feststehend schlägt offen (`vereinsausnahme_nein_trotz_umgehung_offen`, `ausnahme_vorrang_vor_offen`):** Fehlt eine der drei Tatsachen
  der Vereinsausnahme (§ 2 Abs 1 lit d Z 1 bis 3), ist die Ausnahme verneint, auch wenn die Frage der Umgehung (Z 4) offen ist. Steht die
  Ausnahme dagegen fest, entscheidet die Umgehungsfrage mit.
* **Der Vorbehalt kommt nur mit Antwort heraus, wenn alle Wege zur Befreiung entschieden sind (`vorbehalt_braucht_entschiedene_freistellung`):**
  Das Modell sagt „nur im Rahmen bewilligter Schischulen“ erst, wenn die Ausnahme und die für die Art der Tätigkeit maßgebliche Befreiung
  (Unterricht: Ausflugsverkehr, Führen: Berg- und Schiführer) verneint sind; sonst bleibt `offen`, nie „strafbar“.
* **Strafe: 3 000 Euro sind die Obergrenze, nicht die Regel (`strafrahmen_grenze`):** 300 000 Cent genügen, 300 001 nicht; die 300 Euro des
  Landesverwaltungsgerichts liegen im Rahmen (`lvwg_strafe_im_rahmen`).

## Nicht modelliert

* **Lesart zu § 1 Abs 1 lit b:** Der Wortlaut nennt das Führen und Begleiten im freien Schiraum „im Rahmen des Betriebes von Schischulen“. Das
  Modell liest diese Worte als Beschreibung der Art der Tätigkeit und nicht als Einschränkung auf Tätigkeiten, die bereits in einer Schischule
  ausgeübt werden; sonst liefe der Vorbehalt des § 3 Abs 2 für das Führen außerhalb von Schischulen leer. Ebenso ist es Lesart, dass das Führen
  eine „Tätigkeit als Schilehrer“ im Sinn des § 57 Abs 1 lit a ist (§ 9 Abs 1 lit d zählt die Führer zu den Lehrkräften einer Schischule).
  Rechtsprechung dazu wurde nicht gefunden.
* Der Ausflugsverkehr aus anderen Ländern und Staaten (§§ 4a, 4b): `Eingabe.ausflugsverkehr` ist eine Wertung des Aufrufers; die
  Voraussetzungen und Meldungen stehen in `TSchischG.Ausflugsverkehr`. Dass § 3 Abs 2 (Führen im freien Schiraum) den Ausflugsverkehr nicht nennt, wird
  wörtlich genommen (Lesart): Er befreit im Modell nur den Unterricht; ein Führer im Ausflugsverkehr kommt daher auf „Tatbestand erfüllt“, was ein
  Gericht anders sehen könnte (keine Rechtsprechung). Der Umfang der Befugnis der Berg- und Schiführer zum Unterrichten (§ 3 Abs 3) ist nicht
  modelliert (Ergebnis `offen`).
* Die Bewilligung selbst (`TSchischG.Bewilligung`), wer „Berg- und Schiführer“ nach dem Tiroler Bergsportführergesetz ist (Tatsache der Eingabe),
  die Rechtspersönlichkeit von Gesellschaften (die Eingabe nimmt nur, ob die Tätigkeit im Rahmen einer bewilligten Schischule erfolgt),
  Spartenschischulen (§ 5 Abs 1 Satz 2; Befähigung und Name: `TSchischG.Sparte`) und der Berechtigungsumfang.
* Die sinngemäße Geltung von § 8 Abs 4 und § 9 Abs 5 und 6 für ausgenommene Vereinstätigkeit (§ 2 Abs 2) und das übrige Strafrecht
  (Strafzumessung, Verjährung; § 57 Abs 1 lit b bis h und j stehen in `TSchischG/Strafen.lean`).
* Der Versuch (§ 57 Abs 2) und was als „Anbieten“ gilt: `Handlung.anbieten` ist eine Tatsache der Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3, § 57 Abs 1 lit a Tiroler Schischulgesetz 1995, LVwG Tirol LVwG-2018/28/1562-3 | `unentgeltlich_nicht_erfasst`, `vereinsausnahme_nein_trotz_umgehung_offen`, `vorbehalt_braucht_entschiedene_freistellung`, `strafrahmen_grenze`, `lvwg_gesbr_gesellschafter`

namespace AustrianLawLean.TSchischG.Vorbehalt

open AustrianLawLean.Grundlagen.Wertung

/-! ## Anwendungsbereich (§ 1) -/

/-- § 1 Abs 1: die zwei Arten der erfassten Tätigkeit. -/
inductive Art where
  /-- § 1 Abs 1 lit a: erwerbsmäßiges Erteilen von Schiunterricht. -/
  | unterricht
  /-- § 1 Abs 1 lit b: erwerbsmäßiges Führen oder Begleiten von Personen auf Schitouren und Abfahrten im freien Schiraum. -/
  | fuehrenFreierSchiraum
  deriving DecidableEq, Repr

/-- § 2 Abs 1 lit d Z 1 bis 4: die Merkmale der Vereinsausnahme. Z 1 bis 3 sind Tatsachen, Z 4 (Umgehungszweck der Gründung) ist eine Wertung. -/
structure Vereinsausnahme where
  /-- Z 1: ausschließlich für und durch Mitglieder. -/
  nurMitgliederFuerMitglieder : Bool
  /-- Z 2: kein den Aufwand übersteigendes Entgelt an Mitglieder oder Verein. -/
  keinUeberschussEntgelt : Bool
  /-- Z 3: Mitgliedschaft besteht unabhängig von der Teilnahme. -/
  mitgliedschaftUnabhaengig : Bool
  /-- Z 4, verneint formuliert: Die Gründung verfolgt **nicht** den Zweck, den Geltungsbereich zu umgehen (`ja` = kein Umgehungszweck). -/
  keinUmgehungszweck : Wertung
  deriving DecidableEq, Repr

/-- Eine Tätigkeit, deren Zulässigkeit nach §§ 1 bis 3 beurteilt wird. Alle Felder sind Pflichtfelder. -/
structure Eingabe where
  /-- § 1 Abs 1: die Art der Tätigkeit. -/
  art : Art
  /-- § 1 Abs 4: gegen Entgelt ausgeübt. -/
  gegenEntgelt : Bool
  /-- § 1 Abs 4: zur Erzielung eines sonstigen wirtschaftlichen Vorteils ausgeübt. -/
  sonstigerVorteil : Bool
  /-- § 2 Abs 1 lit a: im Rahmen des Dienstes des Bundesheeres oder der Bundespolizei. -/
  dienstBundesheerPolizei : Bool
  /-- § 2 Abs 1 lit b: im Rahmen des Unterrichtes inländischer oder vergleichbarer ausländischer Schulen. -/
  schulunterricht : Bool
  /-- § 2 Abs 1 lit c: im Rahmen einer von einer Körperschaft des öffentlichen Rechtes innerhalb ihres Aufgabenbereiches durchgeführten Ausbildung. -/
  oeffentlichRechtlicheAusbildung : Bool
  /-- § 2 Abs 1 lit d: im Rahmen des satzungsmäßigen Zwecks eines Vereins; `none`, wenn keine Vereinstätigkeit vorliegt. -/
  verein : Option Vereinsausnahme
  /-- § 3 Abs 2: Berg- und Schiführer oder Berg- und Schiführeranwärter nach dem Tiroler Bergsportführergesetz (Tatsache). -/
  bergUndSchifuehrer : Bool
  /-- § 3 Abs 1: Ausflugsverkehr nach dem 2. Abschnitt (§§ 4a, 4b). Der Inhalt dieser Voraussetzungen steht nicht im Modell; `.offen` heißt nicht geprüft. -/
  ausflugsverkehr : Wertung
  deriving DecidableEq, Repr

/-- § 1 Abs 4: erwerbsmäßig ist eine Tätigkeit gegen Entgelt oder zur Erzielung eines sonstigen wirtschaftlichen Vorteils. -/
def erwerbsmaessig (e : Eingabe) : Bool := e.gegenEntgelt || e.sonstigerVorteil

/-! ## Ausnahmen (§ 2) und Vorbehalt (§ 3) -/

/-- § 2 Abs 1 lit d: Die Vereinsausnahme greift, wenn alle vier Merkmale gelten. Fehlt eine der Tatsachen Z 1 bis 3, ist sie verneint, auch wenn
    Z 4 offen ist (feststehend schlägt offen). Ohne Vereinstätigkeit: `nein`. -/
def vereinsausnahme : Option Vereinsausnahme → Wertung
  | none => .nein
  | some v =>
    if v.nurMitgliederFuerMitglieder && v.keinUeberschussEntgelt && v.mitgliedschaftUnabhaengig then v.keinUmgehungszweck
    else .nein

/-- § 2 Abs 1 lit a bis c: Ausnahme nach einer der Tatsachen (`true` heißt: das Gesetz gilt nicht). -/
def ausnahmeTatsache (e : Eingabe) : Bool :=
  e.dienstBundesheerPolizei || e.schulunterricht || e.oeffentlichRechtlicheAusbildung

/-- § 2 Abs 1: das Gesetz gilt nicht, wenn eine der Ausnahmen lit a bis d greift. Eine entschiedene Tatsache (lit a bis c) geht einer
    offenen Vereinsfrage vor. -/
def ausgenommen (e : Eingabe) : Wertung :=
  if ausnahmeTatsache e then .ja else vereinsausnahme e.verein

/-- § 3 Abs 1 und 2: Kann die Tätigkeit ohne Schischule zulässig sein (Berufsrecht der Berg- und Schiführer für das Führen im freien
    Schiraum, Ausflugsverkehr für den Unterricht)? **Lesart:** § 3 Abs 2 nennt den Ausflugsverkehr nicht; er befreit im Modell nur den
    Unterricht (ein Führer im Ausflugsverkehr gilt dann als nicht befreit). Für Berg- und Schiführer, die unterrichten, bleibt es `offen`, solange
    der Ausflugsverkehr nicht bejaht ist: § 3 Abs 3 lässt ihre Befugnis „im Umfang des § 3 Abs. 2 lit. a des Tiroler Bergsportführergesetzes“
    unberührt, der Umfang steht nicht im Modell. -/
def befreitNachParagraph3 (e : Eingabe) : Wertung :=
  match e.art with
  | .unterricht => if e.bergUndSchifuehrer then Wertung.oder e.ausflugsverkehr .offen else e.ausflugsverkehr
  | .fuehrenFreierSchiraum => if e.bergUndSchifuehrer then .ja else .nein

/-- Ergebnis der Einordnung. -/
inductive Einordnung where
  /-- § 1 Abs 1 und 4: nicht erwerbsmäßig, das Gesetz erfasst die Tätigkeit nicht. -/
  | nichtErfasst
  /-- § 2 Abs 1: erfasst, aber ausgenommen; das Gesetz gilt für die Tätigkeit nicht. -/
  | ausgenommen
  /-- § 3: befugt ohne Schischule (Berg- und Schiführer oder Ausflugsverkehr). -/
  | befugtOhneSchischule
  /-- § 3 Abs 1 und 2: nur im Rahmen einer bewilligten Schischule zulässig. -/
  | nurImRahmenBewilligterSchischule
  /-- Ausnahme, Berufsrecht oder Ausflugsverkehr sind nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1 bis § 3: Ordnet die Tätigkeit ein. Reihenfolge: Erwerbsmäßigkeit (§ 1 Abs 4), dann Ausnahme (§ 2), dann Befreiung nach § 3. Die
    Ausnahme „ja“ steht vor der Befreiung nach § 3; sind beide nicht entschieden oder ist die Ausnahme `nein` und die Befreiung offen, bleibt es
    `offen`. -/
def einordnung (e : Eingabe) : Einordnung :=
  if !erwerbsmaessig e then .nichtErfasst
  else match ausgenommen e with
    | .ja => .ausgenommen
    | w =>
      match befreitNachParagraph3 e with
      | .ja => .befugtOhneSchischule
      | .nein => if w = .nein then .nurImRahmenBewilligterSchischule else .offen
      | .offen => .offen

/-- **Satz (§ 1 Abs 4):** Fehlen Entgelt und sonstiger wirtschaftlicher Vorteil, ist die Tätigkeit nicht erfasst, einerlei, welche Ausnahmen,
    Berufsrechte oder Wertungen sonst vorliegen. -/
theorem unentgeltlich_nicht_erfasst (e : Eingabe) (h1 : e.gegenEntgelt = false) (h2 : e.sonstigerVorteil = false) :
    einordnung e = .nichtErfasst := by
  simp [einordnung, erwerbsmaessig, h1, h2]

/-- **Satz (§ 2 Abs 1 lit d, feststehend schlägt offen):** Fehlt eine der drei Tatsachen Z 1 bis 3, ist die Vereinsausnahme verneint, auch wenn
    die Frage des Umgehungszwecks (Z 4) offen ist; bei Z 1 bis 3 gegeben entscheidet Z 4 allein. -/
theorem vereinsausnahme_nein_trotz_umgehung_offen (a b c : Bool) (hn : (a && b && c) = false) :
    vereinsausnahme (some ⟨a, b, c, .offen⟩) = .nein := by
  simp [vereinsausnahme, hn]

/-- **Satz (§ 2 Abs 1 lit d):** Sind Z 1 bis 3 gegeben, entscheidet die Wertung zu Z 4 allein (ausgewiesen: folgt aus der Definition). -/
theorem vereinsausnahme_entscheidet_umgehung (w : Wertung) :
    vereinsausnahme (some ⟨true, true, true, w⟩) = w := by
  simp [vereinsausnahme]

/-- **Satz (§ 2 Abs 1 lit a bis c, Vorrang):** Greift eine der Tatsachen-Ausnahmen lit a bis c und ist die Tätigkeit erwerbsmäßig, ist sie
    ausgenommen, auch wenn die Vereinsfrage offen und Ausflugsverkehr nicht entschieden ist. -/
theorem ausnahme_vorrang_vor_offen (e : Eingabe) (hE : erwerbsmaessig e = true) (hA : ausnahmeTatsache e = true) :
    einordnung e = .ausgenommen := by
  simp [einordnung, hE, ausgenommen, hA]

/-- **Satz (§ 3 Abs 1 und 2):** Ergibt die Einordnung den Vorbehalt (nur im Rahmen bewilligter Schischulen), dann ist die Tätigkeit erwerbsmäßig und
    die Ausnahme nach § 2 und die für die Art der Tätigkeit maßgebliche Befreiung nach § 3 (Unterricht: Ausflugsverkehr, Führen: Berg- und
    Schiführer) als verneint fest. Bleibt eine
    dieser Fragen offen, ist die Einordnung nie dieser Ausgang. -/
theorem vorbehalt_braucht_entschiedene_freistellung (e : Eingabe) (h : einordnung e = .nurImRahmenBewilligterSchischule) :
    erwerbsmaessig e = true ∧ ausgenommen e = .nein ∧ befreitNachParagraph3 e = .nein := by
  unfold einordnung at h
  by_cases hE : erwerbsmaessig e = true
  · simp only [hE, Bool.not_true] at h
    cases ha : ausgenommen e <;> cases hb : befreitNachParagraph3 e <;> simp [ha, hb] at h ⊢ <;> simp [hE]
  · simp [hE] at h

/-! ## Verwaltungsübertretung (§ 57 Abs 1 lit a) -/

/-- § 57 Abs 1 lit a: Ausüben oder (gleichgehalten) Anbieten. -/
inductive Handlung where
  /-- Die Tätigkeit wird ausgeübt. -/
  | ausueben
  /-- Das Erteilen von Schiunterricht wird angeboten (der Ausübung gleichgehalten). -/
  | anbieten
  deriving DecidableEq, Repr

/-- § 57 Abs 1 lit a: Verwaltungsübertretung, wenn die Tätigkeit nur im Rahmen bewilligter Schischulen zulässig ist und nicht in deren Rahmen
    erfolgt. `imRahmenBewilligterSchischule` ist eine Tatsache der Eingabe (die Bewilligung ist Voraussetzung). Das Anbieten ist nach dem
    Wortlaut nur für „die Erteilung von Schiunterricht“ gleichgehalten: Für `Art.unterricht` ändert die Handlung das Ergebnis nicht; für das
    Anbieten des Führens im freien Schiraum regelt § 57 Abs 1 lit a nichts, das Ergebnis ist dort `offen` (nicht `nein`), wo es für das Ausüben `ja` wäre. `nein` auch bei nicht erfassten oder ausgenommenen Tätigkeiten;
    `offen`, solange die Einordnung offen ist und die Tätigkeit nicht im Rahmen einer bewilligten Schischule erfolgt (dann steht `nein` fest). Das `ja` für das Führen im freien Schiraum hängt an der Lesart zu `befreitNachParagraph3`. **Lesart:** Das Ergebnis sagt nur, dass der Tatbestand nach dem Modell erfüllt ist, nicht,
    dass bestraft wird (Verschulden, Strafzumessung und Verjährung bleiben außen). -/
def tatbestandLitA (e : Eingabe) (h : Handlung) (imRahmenBewilligterSchischule : Bool) : Wertung :=
  match einordnung e with
  | .nichtErfasst | .ausgenommen | .befugtOhneSchischule => .nein
  | .nurImRahmenBewilligterSchischule =>
    if imRahmenBewilligterSchischule then .nein
    else if h = .anbieten ∧ e.art = .fuehrenFreierSchiraum then .offen else .ja
  | .offen => if imRahmenBewilligterSchischule then .nein else .offen

/-- **Satz (§ 57 Abs 1 lit a, Anbieten gleich Ausüben beim Schiunterricht):** Für `Art.unterricht` ergeben das Anbieten und das Ausüben dasselbe
    Ergebnis. (Ausgewiesen: folgt aus der Definition von `tatbestandLitA`.) -/
theorem anbieten_gleich_ausueben (e : Eingabe) (b : Bool) (h : e.art = .unterricht) :
    tatbestandLitA e .anbieten b = tatbestandLitA e .ausueben b := by
  simp [tatbestandLitA, h]

/-- § 57 Abs 1: Höchstbetrag der Geldstrafe in Cent (3.000,– Euro). -/
def hoechststrafeCent : Nat := 300000

/-- Liegt die Geldstrafe in Cent im Rahmen des § 57 Abs 1 („bis zu 3.000,– Euro“)? -/
def imStrafrahmen (cent : Nat) : Bool := decide (cent ≤ hoechststrafeCent)

/-- **Satz (§ 57 Abs 1, Grenze beidseitig):** 3.000,– Euro (300 000 Cent) sind noch im Rahmen, ein Cent mehr nicht. -/
theorem strafrahmen_grenze : imStrafrahmen 300000 = true ∧ imStrafrahmen 300001 = false := by decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Ein erwerbsmäßiger Unterricht im Langlaufen, ohne jede Ausnahme, ohne Ausflugsverkehr (Wertung verneint). Alle Annahmen sind
    ausdrücklich gesetzt. -/
def beispielUnterricht : Eingabe :=
  { art := .unterricht, gegenEntgelt := true, sonstigerVorteil := false, dienstBundesheerPolizei := false, schulunterricht := false,
    oeffentlichRechtlicheAusbildung := false, verein := none, bergUndSchifuehrer := false, ausflugsverkehr := .nein }

/-- Beispiel für jeden Ausgang der Einordnung. -/
theorem einordnung_alle_ausgaenge :
    einordnung { beispielUnterricht with gegenEntgelt := false } = .nichtErfasst ∧
    einordnung { beispielUnterricht with schulunterricht := true } = .ausgenommen ∧
    einordnung { beispielUnterricht with ausflugsverkehr := .ja } = .befugtOhneSchischule ∧
    einordnung beispielUnterricht = .nurImRahmenBewilligterSchischule ∧
    einordnung { beispielUnterricht with ausflugsverkehr := .offen } = .offen := by decide

/-- **Anwendung (LVwG Tirol LVwG-2018/28/1562-3, `ECLI:AT:LVWGTI:2019:LVwG.2018.28.1562.3`):** Wer als Gesellschafter einer Gesellschaft bürgerlichen
    Rechts erwerbsmäßig selbst unterrichtet, ohne eine eigene Bewilligung zu haben, erfüllt den Tatbestand des § 57 Abs 1 lit a; die Bewilligung
    eines Mitgesellschafters deckt die Tätigkeit nicht (`imRahmenBewilligterSchischule := false`). Das ist eine Anwendung der Begründung des
    Gerichts auf die Eingabe, keine Aussage über jede Gesellschaft. -/
theorem lvwg_gesbr_gesellschafter : tatbestandLitA beispielUnterricht .ausueben false = .ja := by decide

/-- **Beispiel:** Das Anbieten des Führens im freien Schiraum ist von § 57 Abs 1 lit a nicht gleichgehalten: `offen`, während das Ausüben `ja` ergibt. -/
theorem anbieten_fuehren_offen :
    tatbestandLitA { beispielUnterricht with art := .fuehrenFreierSchiraum } .anbieten false = .offen ∧
    tatbestandLitA { beispielUnterricht with art := .fuehrenFreierSchiraum } .ausueben false = .ja := by decide

/-- Gegenprobe: Im Rahmen einer bewilligten Schischule gibt es keine Verwaltungsübertretung nach lit a. -/
theorem im_rahmen_keine_uebertretung : tatbestandLitA beispielUnterricht .ausueben true = .nein := by decide

/-- Die Strafe von 300 Euro im Verfahren des Landesverwaltungsgerichts (30 000 Cent) liegt im Strafrahmen. -/
theorem lvwg_strafe_im_rahmen : imStrafrahmen 30000 = true := by decide

/-- Die Vereinsausnahme in jedem Ausgang: Z 1 bis 3 gegeben und Umgehung verneint (`ja`), Z 1 bis 3 gegeben und Umgehung offen (`offen`),
    eine Tatsache fehlt (`nein`, auch bei offenem Z 4). -/
theorem vereinsausnahme_alle_ausgaenge :
    vereinsausnahme (some ⟨true, true, true, .ja⟩) = .ja ∧
    vereinsausnahme (some ⟨true, true, true, .offen⟩) = .offen ∧
    vereinsausnahme (some ⟨true, false, true, .offen⟩) = .nein ∧
    vereinsausnahme none = .nein := by decide

/-- **Satz (§ 57 Abs 1 lit a, feststehend schlägt offen):** Erfolgt die Tätigkeit im Rahmen einer bewilligten Schischule, liegt die Übertretung nach lit a
    nie vor, auch wenn Ausnahme oder Ausflugsverkehr offen sind. -/
theorem im_rahmen_nie_uebertretung (e : Eingabe) (h : Handlung) : tatbestandLitA e h true = .nein := by
  unfold tatbestandLitA
  cases einordnung e <;> simp

/-- Ein Berg- und Schiführer, der unterrichtet, bleibt `offen` (§ 3 Abs 3: Umfang der Befugnis nicht modelliert), nicht „Tatbestand erfüllt“. -/
theorem berg_und_schifuehrer_unterricht_offen :
    tatbestandLitA { beispielUnterricht with bergUndSchifuehrer := true } .ausueben false = .offen := by decide

end AustrianLawLean.TSchischG.Vorbehalt
