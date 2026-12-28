import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Pruefung
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.AVG.Befangenheit
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Fahrprüfer: Ausbildung, Weiterbildung, Pflichten, Enthebung (§§ 8 bis 13 FSG-PV)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Fahrprüfungsverordnung, Gesetzesnummer `10012725`: § 8 (`NOR40216801`) ab 1. Oktober 2019, § 9 (`NOR40140897`), § 10 (`NOR40140898`), § 11 (`NOR40147287`) ab 30. Jänner 2013, § 12 (`NOR40140900`),
§ 13 (`NOR40140901`), Anl. 4 (`NOR40226747`) ab 1. Dezember 2020, Ausbildungsplan, Anl. 5 (`NOR40226748`) Weiterbildungsplan, Anl. 6 (`NOR40140911`) Lehrplan Auditor. Bestellung und Berechtigung regelt das FSG (`FSG/Fahrpruefer34`, §§ 34 bis 34b).

§ 8 Abs 7: „Wurde einer der beiden Prüfungsteile nicht bestanden, so darf dieser frühestens nach Ablauf von einem Monat wiederholt werden. Die theoretische Prüfung ist jedenfalls neuerlich abzulegen, wenn die praktische Prüfung nicht innerhalb von 18 Monaten nach Bestehen der
theoretischen Prüfung bestanden wird.“

§ 10 Abs 5: „Hat ein Fahrprüfer die vorgeschriebene Weiterbildung (auch jene gemäß § 34b Abs. 6 FSG) nicht absolviert, so ist dieser Fahrprüfer bis zu Absolvierung der Weiterbildung nicht zur Gutachtenserstellung heranzuziehen.“

§ 13 Abs 1: „Der Fahrprüfer ist vom Landeshauptmann seiner Funktion als Sachverständiger zu entheben, wenn ihm die Lenkberechtigung wegen mangelnder Verkehrszuverlässigkeit entzogen wurde oder er nicht mehr vertrauenswürdig ist (unbeschadet der Bestimmungen des § 128 Abs. 1
KFG 1967).“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **LVwG Steiermark LVwG 41.26-1861/2024** (25. September 2024, `ECLI:AT:LVWGST:2024:LVwG.41.26.1861.2024`): »Weder aus den §§ 34a, 34b, 36 FSG noch aus den §§ 8, 13 FSG-PV sind die Anzahl möglicher Prüfungstermine zur Befähigungsprüfung zu entnehmen und ist somit die
  Behörde nicht verpflichtet, eine bestimmte Anzahl an regelmäßigen Prüfungsterminen anzubieten.« Nicht modelliert.
* **VwGH 2003/11/0187** (21. November 2006, `ECLI:AT:VWGH:2006:2003110187.X01`) nennt § 13 Abs 2 für die Vollziehung durch den Landeshauptmann; der Rechtssatz betrifft das steirische Auskunftspflichtgesetz. Nicht modelliert.
* **VwGH 2004/11/0003** (14. September 2004, `ECLI:AT:VWGH:2004:2004110003.X00`) betrifft § 9 in einer früheren Fassung (Bestellung zum Fahrprüfer, heute in §§ 34 ff FSG). Nicht modelliert.
* Sonst nichts gefunden: RIS ‚FSG-PV §11‘ (VwGH 0, Landesverwaltungsgerichte 5 Treffer, alle zur Fahrprüfung eines Kandidaten), ‚FSG-PV §13‘ (VwGH 1, Landesverwaltungsgerichte 3).

## Befunde

* **Für die Klasse F braucht es keine eigene Prüferprüfung**, nur für A, C und CE (`fsgpv_befaehigung_faelle`).
* **Die Stundensummen stimmen.** Anlage 4 verteilt für die Klasse B 6 + 12 + 8 + 2 = 28 theoretische und 8 + 4 + 8 + 24 = 44 praktische Einheiten (`fsgpv_ue_anlage`), wie § 8 Abs 2 und 3; die Zahlen der anderen Klassen stimmen mit § 8 Abs 4 und 5 überein.

## Spannungen

**Wortlautfragen:**

* § 10 Abs 2 und 3 verlangen die Weiterbildung ‚jeweils innerhalb von‘ zwei und fünf Jahren ‚nach seiner Bestellung‘. Ob die Zeiträume laufend wiederkehren, ist Lesart; das Modell prüft die Menge eines Zeitraums.
* § 13 Abs 1 nennt § 128 Abs 1 KFG (Dauer und Weisungen der Sachverständigen); die Enthebungsgründe stehen dort in Abs 2.
* § 8 Abs 5 schreibt für die Klasse DE ‚.2‘ Einheiten (Druckfehler; Anlage 4 nennt 2).

## Annahmen

* **Lesart:** ‚frühestens nach Ablauf von einem Monat‘: frühester Tag ist der Folgetag des Tages mit derselben Zahl im nächsten Monat.
* Die 18 Monate nach § 8 Abs 7 werden gleich gerechnet wie die 18 Monate der Theorieprüfung nach § 11 Abs 6 FSG (`FSG.Pruefung.fristVerschiebungOffen`).

## Nicht modelliert

* @nicht-modelliert 10012725/p8/abs1: Lehrplan gemäß Anlage 4 und Dauer einer Einheit (50 Minuten).
* @nicht-modelliert 10012725/p8/abs2/z1-6: Inhalte der theoretischen Ausbildung (Katalog).
* @nicht-modelliert 10012725/p8/abs3/z1-4: Inhalte der praktischen Ausbildung (Katalog).
* @nicht-modelliert 10012725/p8/abs6/satz1-2: Kommission nimmt die Prüfung ab, Identität vorher.
* @nicht-modelliert 10012725/p8/abs6/s1/satz1: Ein Vertreter des Ministeriums darf teilnehmen.
* @nicht-modelliert 10012725/p8/abs6/s1/satz4: Beschränkung auf klassenspezifische Inhalte bei Ausdehnung C auf CE.
* @nicht-modelliert 10012725/p8/abs6/s1/satz9-11: Prüfungsfahrzeug der Befähigungsprüfung (§ 7, `Pruefungsfahrzeug`), Sitzplatz und sinngemäße Anwendung des § 6 Abs 6 und 7.
* @nicht-modelliert 10012725/p8/abs9/satz2: Rest der Gebühr an den Landeshauptmann.
* @nicht-modelliert 10012725/p10/abs1: Sachgebiete der Weiterbildung (Anlage 5, Katalog).
* @nicht-modelliert 10012725/p10/abs2/satz3-4: Wahl der Module nach Bedarf, Wiederholung eines Moduls zulässig.
* @nicht-modelliert 10012725/p10/abs3/satz2: Auswahl der Module.
* @nicht-modelliert 10012725/p10/abs4: Anrechnung der Auditorenausbildung; `theorieAngerechnet` rechnet sie als Kurseinheiten.
* @nicht-modelliert 10012725/p11/abs1/satz1: Gutachten zum bestimmten Zeitpunkt.
* @nicht-modelliert 10012725/p11/abs2: Bindung an Weisungen.
* @nicht-modelliert 10012725/p11/abs3: Gegenstand des Gutachtens (Beurteilung) und Unterstützung nach § 3 Abs 6.
* @nicht-modelliert 10012725/p12/abs1: Audits, Auswahl, Sollzahl drei, Berichte.
* @nicht-modelliert 10012725/p12/abs2/satz2-3: Inhalt und Ort der Auffrischung.
* @nicht-modelliert 10012725/p12/abs3: Ankündigung und Ablauf der Audits.
* @nicht-modelliert 10012725/p12/abs4/satz1: Gelegenheit zur Stellungnahme.
* @nicht-modelliert 10012725/p12/abs4/satz2: Zusätzliche Weiterbildung vorschreiben und neuerliches Audit (Behördenweg, ‚erforderlichenfalls‘).
* @nicht-modelliert 10012725/p12/abs4/satz4: Weitere Heranziehung nach Aussetzung.
* @nicht-modelliert 10012725/p12/abs5: Unangekündigte Audits.
* @nicht-modelliert 10012725/p12/abs6: Berichtspflicht über das Führerscheinregister.
* @nicht-modelliert 10012725/p13/abs2: Prüfung der Eignung bei Verdacht; ‚allenfalls‘ Enthebung ist Ermessen.
* @nicht-modelliert 10012725/anl4: Lehrplan (Katalog); die Einheiten stehen in `ueTheorie`, `uePraxis` und `fsgpv_ue_anlage`.
* @nicht-modelliert 10012725/anl5: Weiterbildungsmodule (Katalog).
* @nicht-modelliert 10012725/anl6: Lehrplan Auditor (Katalog).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 bis 13 FSG-PV (Ausbildung, Befähigungsprüfung, Weiterbildung, Befangenheit, Auditor, Enthebung) | `fsgpv_ue_anlage`, `fsgpv_befaehigung_faelle`, `fsgpv_weiterbildung`, `fsgpv_pflichten`, `fsgpv_pruefer_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.FSGPV.PrueferAusbildung8

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse)
open AustrianLawLean.FSG.Stichtag (seit)

/-! ## Ausbildung (§ 8 Abs 1 bis 5) -/

/-- § 8 Abs 2 und 4: Unterrichtseinheiten der theoretischen Ausbildung; für B die Grundausbildung, für die anderen die Zusatzausbildung. Wer vor dem 1. Oktober 2019 begonnen hat (§ 18 Abs 15) oder sonstige Klassen: `none`.

* @key 10012725/p8/abs2/satz1
* @key 10012725/p8/abs4 -/
def ueTheorie (ausbildungsbeginn : Datum) : Klasse → Option Nat :=
  fun k => if Datum.lt ausbildungsbeginn ⟨2019, 10, 1⟩ then none else
    match k with
    | .B => some 28 | .A => some 4 | .BE => some 2 | .C => some 6 | .CE => some 2 | .D => some 4 | .DE => some 2 | .F => some 2
    | _ => none

/-- § 8 Abs 3 und 5: Unterrichtseinheiten der praktischen Ausbildung (F hat keine).

* @key 10012725/p8/abs3/satz1
* @key 10012725/p8/abs5 -/
def uePraxis (ausbildungsbeginn : Datum) : Klasse → Option Nat :=
  fun k => if Datum.lt ausbildungsbeginn ⟨2019, 10, 1⟩ then none else
    match k with
    | .B => some 44 | .A => some 8 | .BE => some 2 | .C => some 8 | .CE => some 4 | .D => some 4 | .DE => some 2
    | _ => none

/-- Die Zahlen der Anlage 4: I.1.1 bis I.1.4 (6, 12, 8, 2) und I.2.1 bis I.2.4 (8, 4, 8, 24) für B; II bis VI für die anderen Klassen. -/
theorem fsgpv_ue_anlage :
    ueTheorie ⟨2026, 1, 1⟩ .B = some (6 + 12 + 8 + 2) ∧ uePraxis ⟨2026, 1, 1⟩ .B = some (8 + 4 + 8 + 24) ∧
    ueTheorie ⟨2026, 1, 1⟩ .A = some 4 ∧ uePraxis ⟨2026, 1, 1⟩ .A = some (4 + 4) ∧ ueTheorie ⟨2026, 1, 1⟩ .BE = some 2 ∧ uePraxis ⟨2026, 1, 1⟩ .BE = some 2 ∧
    ueTheorie ⟨2026, 1, 1⟩ .C = some 6 ∧ uePraxis ⟨2026, 1, 1⟩ .C = some (2 + 6) ∧ ueTheorie ⟨2026, 1, 1⟩ .CE = some 2 ∧ uePraxis ⟨2026, 1, 1⟩ .CE = some (2 + 2) ∧
    ueTheorie ⟨2026, 1, 1⟩ .D = some 4 ∧ uePraxis ⟨2026, 1, 1⟩ .D = some (2 + 2) ∧ ueTheorie ⟨2026, 1, 1⟩ .DE = some 2 ∧ uePraxis ⟨2026, 1, 1⟩ .DE = some (1 + 1) ∧
    ueTheorie ⟨2026, 1, 1⟩ .F = some 2 ∧ uePraxis ⟨2026, 1, 1⟩ .F = none ∧ ueTheorie ⟨2019, 9, 30⟩ .B = none ∧ ueTheorie ⟨2026, 1, 1⟩ .C1 = none := by
  decide +kernel

/-! ## Befähigungsprüfung (§ 8 Abs 6 bis 9) -/

/-- § 8 Abs 6 Schlussteil Sätze 2, 3 und 5: Braucht die weitere Klasse eine eigene Prüfung? Nur A, C, CE (Satz 2: ‚nur‘); BE, D, DE und F nicht. Werden C und CE angestrebt, genügt die CE-Prüfung. Für andere Klassen (B ist die Grundklasse) nicht geregelt. Gelesen ab 1. Oktober 2019.

* @key 10012725/p8/abs6/s1/satz2
* @key 10012725/p8/abs6/s1/satz3
* @key 10012725/p8/abs6/s1/satz5 -/
def pruefungNoetig (tag : Datum) (ceAuchAngestrebt : Bool) (k : Klasse) : Wertung :=
  seit ⟨2019, 10, 1⟩ tag
    (match k with
     | .A | .CE => .ja
     | .C => ofBool (!ceAuchAngestrebt)
     | .BE | .D | .DE | .F => .nein
     | _ => .offen)

/-- § 8 Abs 6 Schlussteil Satz 6: Darf ein B-Prüfer zu Prüfungen der Klasse F eingeteilt werden? Nicht ohne die Ausbildung nach Abs 4. Gelesen ab 1. Oktober 2019.

* @key 10012725/p8/abs6/s1/satz6 -/
def fEinteilungErlaubt (tag : Datum) (ausbildungFAbsolviert : Bool) : Wertung := seit ⟨2019, 10, 1⟩ tag (if ausbildungFAbsolviert then .offen else .nein)

/-- § 8 Abs 6 Z 1 und 2, Schlussteil Sätze 7 und 8: Genügt die Dauer der Teile? Klasse B: Theorie mindestens 45 Minuten, davon klassenspezifisch mindestens 30, Praxis mindestens 45; dazu das Fachgespräch Verkehrssinnbildung von ‚ca. 15 Minuten‘, ob es geführt wurde, ist eine Wertung (`verkehrssinnGespraech`), keine Minutengrenze.
    Weitere Klassen: Dieser Teil entfällt, die Praxis darf auf mindestens 30 Minuten verkürzt werden; eine Theoriedauer nennt der Text nicht, daher ist bei genügender Praxis `offen`. Unmögliche Zahlen: `offen`. Gelesen ab 1. Oktober 2019.

* @key 10012725/p8/abs6/satz3
* @key 10012725/p8/abs6/z1
* @key 10012725/p8/abs6/z2
* @key 10012725/p8/abs6/s1/satz7
* @key 10012725/p8/abs6/s1/satz8 -/
def pruefungsdauerGenuegt (tag : Datum) (weitereKlasse : Bool) (theorieMinuten klassenMinuten praxisMinuten : Nat) (verkehrssinnGespraech : Wertung) : Wertung :=
  seit ⟨2019, 10, 1⟩ tag
    (if decide (theorieMinuten < klassenMinuten) then .offen
     else if weitereKlasse then (if decide (30 ≤ praxisMinuten) then .offen else .nein)
     else und (ofBool (decide (45 ≤ theorieMinuten) && decide (30 ≤ klassenMinuten) && decide (45 ≤ praxisMinuten))) verkehrssinnGespraech)

/-- § 8 Abs 7 Satz 1: Darf ein nicht bestandener Teil wiederholt werden? Nach Ablauf von einem Monat.

* @key 10012725/p8/abs7/satz1 -/
def befaehigungWiederholbar (nichtBestanden heute : Datum) : Wertung :=
  seit ⟨2019, 10, 1⟩ nichtBestanden (ofBool (Datum.le (Datum.folgetag (Datum.plusMonate nichtBestanden 1)) heute))

/-- § 8 Abs 7 Satz 2: Gilt die bestandene Theorie noch, wenn die praktische Prüfung an diesem Tag bestanden wird (innerhalb von 18 Monaten)? Freier letzter Tag wie bei § 11 Abs 6 FSG.

* @key 10012725/p8/abs7/satz2 -/
def befaehigungTheorieGilt (theorieBestanden praxisBestanden : Datum) : Wertung :=
  seit ⟨2019, 10, 1⟩ theorieBestanden (FSG.Pruefung.fristVerschiebungOffen theorieBestanden (Datum.plusMonate theorieBestanden 18) praxisBestanden)

/-- § 8 Abs 8: Gebühr je Antritt in Cent: B 400 Euro, A, C oder CE 200 Euro. Andere Klassen haben keine Prüfung.

* @key 10012725/p8/abs8 -/
def befaehigungsGebuehrCent (tag : Datum) (k : Klasse) : Option Nat :=
  if Datum.lt tag ⟨2019, 10, 1⟩ then none else
    match k with
    | .B => some 40000 | .A | .C | .CE => some 20000 | _ => none

/-- § 8 Abs 9 Satz 1: Vergütung eines Prüferprüfers in Cent: 25 Prozent, wenn er einer Gebietskörperschaft angehört, nicht im Ruhestand ist und in der Dienstzeit abnimmt; sonst nennt der Satz nichts.

* @key 10012725/p8/abs9/satz1 -/
def prueferPrueferVerguetungCent (gebuehrCent : Nat) (dienstzeitBediensteterAktiv : Bool) : Option Nat :=
  if dienstzeitBediensteterAktiv then some (gebuehrCent * 25 / 100) else none

/-- Befähigungsprüfung: welche Klasse, wie lang, Wiederholung nach einem Monat, Theorie 18 Monate, Gebühren. -/
theorem fsgpv_befaehigung_faelle :
    pruefungNoetig ⟨2026, 12, 28⟩ false .C = .ja ∧ pruefungNoetig ⟨2026, 12, 28⟩ true .C = .nein ∧ pruefungNoetig ⟨2026, 12, 28⟩ true .CE = .ja ∧ pruefungNoetig ⟨2026, 12, 28⟩ false .D = .nein ∧ pruefungNoetig ⟨2026, 12, 28⟩ false .A = .ja ∧
    pruefungNoetig ⟨2026, 12, 28⟩ false .F = .nein ∧ pruefungNoetig ⟨2026, 12, 28⟩ false .B = .offen ∧ pruefungNoetig ⟨2019, 10, 1⟩ false .F = .nein ∧ pruefungNoetig ⟨2019, 9, 30⟩ false .F = .offen ∧
    fEinteilungErlaubt ⟨2026, 12, 28⟩ false = .nein ∧ fEinteilungErlaubt ⟨2026, 12, 28⟩ true = .offen ∧ fEinteilungErlaubt ⟨2019, 10, 1⟩ false = .nein ∧ fEinteilungErlaubt ⟨2019, 9, 30⟩ false = .offen ∧
    pruefungsdauerGenuegt ⟨2026, 12, 28⟩ false 45 30 45 .ja = .ja ∧ pruefungsdauerGenuegt ⟨2026, 12, 28⟩ false 45 30 45 .nein = .nein ∧ pruefungsdauerGenuegt ⟨2026, 12, 28⟩ false 45 30 45 .offen = .offen ∧
    pruefungsdauerGenuegt ⟨2026, 12, 28⟩ false 44 30 45 .ja = .nein ∧ pruefungsdauerGenuegt ⟨2026, 12, 28⟩ false 45 29 45 .ja = .nein ∧ pruefungsdauerGenuegt ⟨2026, 12, 28⟩ false 45 30 44 .ja = .nein ∧
    pruefungsdauerGenuegt ⟨2026, 12, 28⟩ true 20 20 30 .nein = .offen ∧ pruefungsdauerGenuegt ⟨2026, 12, 28⟩ true 30 30 29 .ja = .nein ∧ pruefungsdauerGenuegt ⟨2026, 12, 28⟩ false 45 46 45 .ja = .offen ∧
    pruefungsdauerGenuegt ⟨2019, 10, 1⟩ false 45 45 45 .ja = .ja ∧ pruefungsdauerGenuegt ⟨2019, 9, 30⟩ false 45 45 45 .ja = .offen ∧
    befaehigungWiederholbar ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = .nein ∧ befaehigungWiederholbar ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = .ja ∧ befaehigungWiederholbar ⟨2019, 9, 30⟩ ⟨2026, 1, 1⟩ = .offen ∧
    befaehigungTheorieGilt ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = .ja ∧ befaehigungTheorieGilt ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = .nein ∧
    befaehigungsGebuehrCent ⟨2026, 12, 28⟩ .B = some 40000 ∧ befaehigungsGebuehrCent ⟨2026, 12, 28⟩ .C = some 20000 ∧ befaehigungsGebuehrCent ⟨2026, 12, 28⟩ .D = none ∧
    prueferPrueferVerguetungCent 40000 true = some 10000 ∧ prueferPrueferVerguetungCent 40000 false = none := by
  decide +kernel

/-! ## Kommission (§ 9) -/

/-- § 9 Abs 1: Ist ein Kommissionsmitglied mit diesen Klassen als Prüfer für die angestrebte Klasse qualifiziert? Die Klasse selbst; für D(D1) und DE(D1E) genügt CE, für F genügt B.

* @key 10012725/p9/abs1 -/
def mitgliedQualifiziert (antrag : Klasse) (klassen : List Klasse) : Bool :=
  klassen.contains antrag || ((antrag == .D || antrag == .D1 || antrag == .DE || antrag == .D1E) && klassen.contains .CE) || (antrag == .F && klassen.contains .B)

/-- § 9 Abs 1: Ist die Kommission ordentlich? Ohne zwei Mitglieder oder ohne ein für die angestrebte Klasse qualifiziertes nein; sonst `offen`, denn die Kommission braucht auch ‚besonders qualifizierte‘ Prüfer oder Sachverständige, die der Landeshauptmann aus dem Personalstand einer Gebietskörperschaft heranzieht (nicht Eingabe). -/
def kommissionZulaessig (tag : Datum) (antrag : Klasse) (mitglieder : List (List Klasse)) : Wertung :=
  seit ⟨2013, 1, 19⟩ tag (if mitglieder.length == 2 && mitglieder.any (mitgliedQualifiziert antrag) then .offen else .nein)

/-- § 9 Abs 2: Darf jemand Fahrprüferprüfer sein? Nur mit mindestens fünf Jahren Tätigkeit; darunter nein, sonst hängt es vom Übrigen ab.

* @key 10012725/p9/abs2 -/
def prueferPrueferAusgeschlossen (tag : Datum) (jahreTaetig : Nat) : Wertung :=
  seit ⟨2013, 1, 19⟩ tag (if jahreTaetig < 5 then .ja else .offen)

/-! ## Weiterbildung (§ 10) -/

/-- § 10 Abs 2 Sätze 1 und 2: Angerechnete theoretische Weiterbildung in Einheiten: Kurse plus Erfahrungsaustausch mit höchstens acht Einheiten je Jahr (zwei Jahre). -/
def theorieAngerechnet (kurse austauschJahr1 austauschJahr2 : Nat) : Nat := kurse + min austauschJahr1 8 + min austauschJahr2 8

/-- § 10 Abs 2: 32 Einheiten theoretische Weiterbildung innerhalb von zwei Jahren.

* @key 10012725/p10/abs2/satz1
* @key 10012725/p10/abs2/satz2 -/
def theorieWeiterbildungErfuellt (tag : Datum) (kurse austauschJahr1 austauschJahr2 : Nat) : Wertung :=
  seit ⟨2013, 1, 19⟩ tag (ofBool (decide (32 ≤ theorieAngerechnet kurse austauschJahr1 austauschJahr2)))

/-- § 10 Abs 3: 40 Einheiten praktische Weiterbildung innerhalb von fünf Jahren.

* @key 10012725/p10/abs3/satz1 -/
def praxisWeiterbildungErfuellt (tag : Datum) (einheiten : Nat) : Wertung := seit ⟨2013, 1, 19⟩ tag (ofBool (decide (40 ≤ einheiten)))

/-- § 10 Abs 5: Darf der Prüfer zu Gutachten herangezogen werden? Bei nicht absolvierter Weiterbildung nicht; sonst hängt es vom Übrigen ab.

* @key 10012725/p10/abs5 -/
def heranziehungNachWeiterbildung (tag : Datum) (weiterbildungAbsolviert : Bool) : Wertung :=
  seit ⟨2013, 1, 19⟩ tag (if weiterbildungAbsolviert then .offen else .nein)

/-- Weiterbildung: an der Grenze 32 und 40; Austausch höchstens acht je Jahr. -/
theorem fsgpv_weiterbildung :
    theorieWeiterbildungErfuellt ⟨2026, 12, 28⟩ 16 8 8 = .ja ∧ theorieWeiterbildungErfuellt ⟨2026, 12, 28⟩ 16 8 7 = .nein ∧
    theorieWeiterbildungErfuellt ⟨2026, 12, 28⟩ 16 16 0 = .nein ∧ theorieAngerechnet 0 20 20 = 16 ∧
    praxisWeiterbildungErfuellt ⟨2026, 12, 28⟩ 40 = .ja ∧ praxisWeiterbildungErfuellt ⟨2026, 12, 28⟩ 39 = .nein ∧
    heranziehungNachWeiterbildung ⟨2026, 12, 28⟩ false = .nein ∧ heranziehungNachWeiterbildung ⟨2026, 12, 28⟩ true = .offen ∧
    kommissionZulaessig ⟨2026, 12, 28⟩ .D [[.CE], [.B]] = .offen ∧ kommissionZulaessig ⟨2026, 12, 28⟩ .C [[.B], [.B]] = .nein ∧ kommissionZulaessig ⟨2026, 12, 28⟩ .F [[.B], [.A]] = .offen ∧
    kommissionZulaessig ⟨2026, 12, 28⟩ .B [[.B]] = .nein ∧
    prueferPrueferAusgeschlossen ⟨2026, 12, 28⟩ 4 = .ja ∧ prueferPrueferAusgeschlossen ⟨2026, 12, 28⟩ 5 = .offen := by
  decide +kernel

/-! ## Pflichten, Auditor, Enthebung (§§ 11 bis 13) -/

/-- Was der Prüfer bei einer Einteilung darf und muss. -/
inductive Einteilung where
  | mussAblehnen | darfAblehnen | darfNichtAblehnen | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Satz 2: Muss oder darf der Prüfer die Einteilung ablehnen? Bei Befangenheit nach § 7 Abs 1 AVG (`AVG.Befangenheit.befangen`) muss er; sonst nur bei berücksichtigungswürdigen Gründen.

* @key 10012725/p11/abs1/satz2 -/
def einteilung (tag : Datum) (befangen beruecksichtigungswuerdigeGruende : Wertung) : Einteilung :=
  if Datum.lt tag ⟨2013, 1, 30⟩ then .offen else
    match befangen, beruecksichtigungswuerdigeGruende with
    | .ja, _ => .mussAblehnen
    | .offen, _ => .offen
    | .nein, .ja => .darfAblehnen
    | .nein, .nein => .darfNichtAblehnen
    | .nein, .offen => .offen

/-- § 11 Abs 4: Wäre das Vernichten der Aufzeichnungen verfrüht? `ja`, wenn sie noch nicht fünf Jahre aufbewahrt sind (‚zumindest fünf Jahre‘); danach sagt der Satz nichts (`offen`).

* @key 10012725/p11/abs4 -/
def vernichtenVerfrueht (tag : Datum) (jahreAufbewahrt : Nat) : Wertung := seit ⟨2013, 1, 30⟩ tag (if jahreAufbewahrt < 5 then .ja else .offen)

/-- § 11 Abs 5: Muss der Prüfer den Landeshauptmann verständigen? Bei Mängeln, die auf gravierende Ausbildungsmängel hinweisen, oder anderen prüfungsrelevanten Mängeln, die keinen ordnungsgemäßen Ablauf gewährleisten.

* @key 10012725/p11/abs5 -/
def verstaendigungsPflicht (tag : Datum) (ausbildungsmaengelGravierend ablaufNichtGewaehrleistet : Wertung) : Wertung :=
  seit ⟨2013, 1, 30⟩ tag (oder ausbildungsmaengelGravierend ablaufNichtGewaehrleistet)

/-- § 12 Abs 2 Z 1 bis 3: Darf der Fahrprüfer als Auditor herangezogen werden? Ohne fünf Jahre als Prüfer, die Berechtigung für die auditierte Klasse (C reicht für D(D1) und DE(D1E), B für F) oder die Auditorenausbildung nein (‚nur‘). Sonst `offen`: Die Sätze sind notwendig, nicht hinreichend (etwa die Weiterbildung alle drei Jahre, `auditorWeiterbildungErfuellt`).

* @key 10012725/p12/abs2/satz1
* @key 10012725/p12/abs2/z1
* @key 10012725/p12/abs2/z2
* @key 10012725/p12/abs2/z3 -/
def auditorZulaessig (tag : Datum) (jahrePruefer : Nat) (pruefKlassen : List Klasse) (auditKlasse : Klasse) (ausbildung : Bool) : Wertung :=
  seit ⟨2013, 1, 19⟩ tag (if decide (5 ≤ jahrePruefer) && ausbildung &&
    (pruefKlassen.contains auditKlasse || ((auditKlasse == .D || auditKlasse == .D1 || auditKlasse == .DE || auditKlasse == .D1E) && pruefKlassen.contains .C) || (auditKlasse == .F && pruefKlassen.contains .B))
    then .offen else .nein)

/-- § 12 Abs 2 Schlussteil Satz 1: Weiterbildung der Auditoren: acht Einheiten je Zeitraum von drei Jahren.

* @key 10012725/p12/abs2/satz1 -/
def auditorWeiterbildungErfuellt (tag : Datum) (einheitenImZeitraum : Nat) : Wertung := seit ⟨2013, 1, 19⟩ tag (ofBool (decide (8 ≤ einheitenImZeitraum)))

/-- § 12 Abs 4 Satz 3: Werden auch beim neuerlichen Audit gravierende Mängel festgestellt, darf der Prüfer nicht mehr zu Gutachten herangezogen werden.

* @key 10012725/p12/abs4/satz3 -/
def heranziehungNachAudit (tag : Datum) (maengelErstesAudit maengelWiederholungsaudit : Wertung) : Wertung :=
  seit ⟨2013, 1, 19⟩ tag (if und maengelErstesAudit maengelWiederholungsaudit = .ja then .nein else .offen)

/-- § 13 Abs 1: Ist der Prüfer zwingend zu entheben? Wenn die Lenkberechtigung wegen mangelnder Verkehrszuverlässigkeit entzogen wurde oder er nicht mehr vertrauenswürdig ist. Ein `nein` heißt nur: nicht nach Abs 1.

* @key 10012725/p13/abs1 -/
def enthebungNachAbs1 (tag : Datum) (entzogenWegenUnzuverlaessigkeit nichtVertrauenswuerdig : Wertung) : Wertung :=
  seit ⟨2013, 1, 19⟩ tag (oder entzogenWegenUnzuverlaessigkeit nichtVertrauenswuerdig)

/-- § 13 Abs 3: Ist die Wiederbestellung möglich? Erst nach Ablauf der von der Behörde festgelegten Frist.

* @key 10012725/p13/abs3 -/
def wiederbestellungMoeglich (tag fristEnde : Datum) : Wertung := seit ⟨2013, 1, 19⟩ tag (if Datum.lt fristEnde tag then .offen else .nein)

/-- Pflichten und Folgen an Fällen. -/
theorem fsgpv_pflichten :
    einteilung ⟨2026, 12, 28⟩ .ja .nein = .mussAblehnen ∧ einteilung ⟨2026, 12, 28⟩ .nein .ja = .darfAblehnen ∧ einteilung ⟨2026, 12, 28⟩ .nein .nein = .darfNichtAblehnen ∧
    einteilung ⟨2026, 12, 28⟩ .offen .ja = .offen ∧ einteilung ⟨2012, 1, 1⟩ .ja .ja = .offen ∧
    vernichtenVerfrueht ⟨2026, 12, 28⟩ 4 = .ja ∧ vernichtenVerfrueht ⟨2026, 12, 28⟩ 5 = .offen ∧
    verstaendigungsPflicht ⟨2026, 12, 28⟩ .ja .nein = .ja ∧ verstaendigungsPflicht ⟨2026, 12, 28⟩ .nein .nein = .nein ∧
    auditorZulaessig ⟨2026, 12, 28⟩ 5 [.C] .D true = .offen ∧ auditorZulaessig ⟨2026, 12, 28⟩ 4 [.C] .D true = .nein ∧ auditorZulaessig ⟨2026, 12, 28⟩ 5 [.B] .F true = .offen ∧
    auditorZulaessig ⟨2026, 12, 28⟩ 5 [.B] .C true = .nein ∧ auditorZulaessig ⟨2026, 12, 28⟩ 5 [.C] .C false = .nein ∧
    auditorWeiterbildungErfuellt ⟨2026, 12, 28⟩ 8 = .ja ∧ auditorWeiterbildungErfuellt ⟨2026, 12, 28⟩ 7 = .nein ∧
    heranziehungNachAudit ⟨2026, 12, 28⟩ .ja .ja = .nein ∧ heranziehungNachAudit ⟨2026, 12, 28⟩ .ja .nein = .offen ∧
    enthebungNachAbs1 ⟨2026, 12, 28⟩ .ja .nein = .ja ∧ enthebungNachAbs1 ⟨2026, 12, 28⟩ .nein .nein = .nein ∧
    wiederbestellungMoeglich ⟨2026, 12, 28⟩ ⟨2026, 12, 28⟩ = .nein ∧ wiederbestellungMoeglich ⟨2026, 12, 28⟩ ⟨2026, 12, 27⟩ = .offen := by
  decide +kernel

/-! ## Grenzen -/

/-- Stichtage der Funktionen (erster Tag und Tag davor) und die Klassen, für die eine andere Berechtigung genügt. -/
theorem fsgpv_pruefer_grenzen :
    ueTheorie ⟨2019, 10, 1⟩ .B = some 28 ∧ ueTheorie ⟨2019, 9, 30⟩ .B = none ∧
    uePraxis ⟨2019, 10, 1⟩ .B = some 44 ∧ uePraxis ⟨2019, 9, 30⟩ .B = none ∧
    befaehigungsGebuehrCent ⟨2019, 10, 1⟩ .B = some 40000 ∧ befaehigungsGebuehrCent ⟨2019, 9, 30⟩ .B = none ∧
    kommissionZulaessig ⟨2013, 1, 19⟩ .B [[.B], [.B]] = .offen ∧ kommissionZulaessig ⟨2013, 1, 19⟩ .B [[.B]] = .nein ∧ kommissionZulaessig ⟨2013, 1, 18⟩ .B [[.B]] = .offen ∧
    prueferPrueferAusgeschlossen ⟨2013, 1, 19⟩ 4 = .ja ∧ prueferPrueferAusgeschlossen ⟨2013, 1, 18⟩ 4 = .offen ∧
    theorieWeiterbildungErfuellt ⟨2013, 1, 19⟩ 32 0 0 = .ja ∧ theorieWeiterbildungErfuellt ⟨2013, 1, 18⟩ 32 0 0 = .offen ∧
    praxisWeiterbildungErfuellt ⟨2013, 1, 19⟩ 40 = .ja ∧ praxisWeiterbildungErfuellt ⟨2013, 1, 18⟩ 40 = .offen ∧
    heranziehungNachWeiterbildung ⟨2013, 1, 19⟩ false = .nein ∧ heranziehungNachWeiterbildung ⟨2013, 1, 18⟩ false = .offen ∧
    auditorZulaessig ⟨2013, 1, 19⟩ 5 [.C] .C true = .offen ∧ auditorZulaessig ⟨2013, 1, 19⟩ 4 [.C] .C true = .nein ∧ auditorZulaessig ⟨2013, 1, 18⟩ 4 [.C] .C true = .offen ∧
    auditorWeiterbildungErfuellt ⟨2013, 1, 19⟩ 8 = .ja ∧ auditorWeiterbildungErfuellt ⟨2013, 1, 18⟩ 8 = .offen ∧
    heranziehungNachAudit ⟨2013, 1, 19⟩ .ja .ja = .nein ∧ heranziehungNachAudit ⟨2013, 1, 18⟩ .ja .ja = .offen ∧
    enthebungNachAbs1 ⟨2013, 1, 19⟩ .ja .nein = .ja ∧ enthebungNachAbs1 ⟨2013, 1, 18⟩ .ja .nein = .offen ∧
    einteilung ⟨2013, 1, 30⟩ .nein .nein = .darfNichtAblehnen ∧ einteilung ⟨2013, 1, 29⟩ .nein .nein = .offen ∧
    vernichtenVerfrueht ⟨2013, 1, 30⟩ 4 = .ja ∧ vernichtenVerfrueht ⟨2013, 1, 29⟩ 4 = .offen ∧
    verstaendigungsPflicht ⟨2013, 1, 30⟩ .ja .nein = .ja ∧ verstaendigungsPflicht ⟨2013, 1, 29⟩ .ja .nein = .offen ∧
    wiederbestellungMoeglich ⟨2013, 1, 19⟩ ⟨2013, 1, 19⟩ = .nein ∧ wiederbestellungMoeglich ⟨2013, 1, 18⟩ ⟨2013, 1, 19⟩ = .offen ∧
    befaehigungWiederholbar ⟨2019, 10, 1⟩ ⟨2026, 12, 28⟩ = .ja ∧
    befaehigungTheorieGilt ⟨2019, 10, 1⟩ ⟨2019, 11, 1⟩ = .ja ∧ befaehigungTheorieGilt ⟨2019, 9, 30⟩ ⟨2019, 11, 1⟩ = .offen ∧
    [.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].all (fun k => mitgliedQualifiziert k [k]) = true ∧
    [.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].flatMap (fun k => ([.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].filter (fun b => b != k && mitgliedQualifiziert k [b])).map (fun b => (k, b))) =
      [(.D1, .CE), (.D1E, .CE), (.D, .CE), (.DE, .CE), (.F, .B)] ∧
    [.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].flatMap (fun k => ([.AM, .A1, .A2, .A, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE, .F].filter (fun b => b != k && auditorZulaessig ⟨2026, 12, 28⟩ 5 [b] k true == .offen)).map (fun b => (k, b))) =
      [(.D1, .C), (.D1E, .C), (.D, .C), (.DE, .C), (.F, .B)] := by
  decide +kernel

end AustrianLawLean.FSGPV.PrueferAusbildung8
