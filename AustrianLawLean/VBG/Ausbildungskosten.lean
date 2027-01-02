import AustrianLawLean.BDG.Aufloesung
import AustrianLawLean.GehG.Gehaltsschema

/-!
# Vertragsbedienstete des Bundes: Ersatz der Ausbildungskosten und Folgebeschäftigung (§§ 30, 30a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`),
§ 30 (`NOR40212494`), § 30a (`NOR40265665`).
Personenkreis: Vertragsbedienstete des Bundes. Nicht Beamtinnen und Beamte (für sie § 20 BDG, `BDG.Aufloesung`), nicht Landes- und
Gemeindebedienstete.

Zitate:
* **§ 30 Abs 5 VBG:** „Eine Vertragsbedienstete oder ein Vertragsbediensteter hat dem Bund im Fall des Endens des Dienstverhältnisses durch einverständliche Lösung (Abs. 1 Z 2), durch vorzeitige Auflösung (§ 34) oder durch Kündigung (§ 32) die Ausbildungskosten zu ersetzen. Der Ersatz der Ausbildungskosten reduziert sich pro vollendetem Monat des Dienstverhältnisses nach der Beendigung der Ausbildung um ein Achtundvierzigstel, bei Pilotinnen und Piloten um ein Sechsundneunzigstel.“
* **§ 30 Abs 5 Z 1 bis 3 VBG:** „das Dienstverhältnis vom Dienstgeber aus den im § 32 Abs. 2 Z 2 und 5 und Abs. 4 angeführten Gründen gekündigt worden ist,“ „die oder der Vertragsbedienstete aus den im § 34 Abs. 5 angeführten wichtigen Gründen aus dem Dienstverhältnis ausgetreten ist oder“ „die Ausbildungskosten für die betreffende Verwendung das Sechsfache des Referenzbetrages gemäß § 3 Abs. 4 GehG nicht übersteigen.“
* **§ 30 Abs 6 VBG:** „Bei der Ermittlung der Ausbildungskosten sind“ „die Kosten einer Grundausbildung,“ „die Kosten, die dem Bund aus Anlaß der Vertretung des Vertragsbediensteten während der Ausbildung erwachsen sind, und“ „die dem Vertragsbediensteten während der Ausbildung zugeflossenen Bezüge, mit Ausnahme der durch die Teilnahme an der Ausbildung verursachten Reisegebühren,“ „nicht zu berücksichtigen.“
* **§ 30 Abs 7 VBG:** „Bei der Reduktion des Ersatzes der Ausbildungskosten nach Abs. 5 zweiter Satz sind Zeiten eines Karenzurlaubs, mit Ausnahme einer Karenz nach dem MSchG oder VKG, nicht zu berücksichtigen.“
* **§ 30a Abs 1 Schlussteil VBG:** „tätig zu werden, wenn die Ausübung dieser Tätigkeit geeignet ist, das Vertrauen der Allgemeinheit in die sachliche Wahrnehmung ihrer oder seiner vormals dienstlichen Aufgaben zu beeinträchtigen. Für den Fall des Zuwiderhandelns hat die oder der Vertragsbedienstete dem Bund eine Konventionalstrafe in Höhe des Dreifachen des für den letzten Monat des Dienstverhältnisses gebührenden Monatsentgelts zu leisten.“
* **§ 30a Abs 2 Z 2 und 4 VBG:** „das für den letzten Monat des Dienstverhältnisses gebührende Entgelt das Zwanzigfache der täglichen Höchstbeitragsgrundlage nach § 45 ASVG nicht übersteigt,“ „der Dienstgeber das Dienstverhältnis löst, sofern keiner der in § 32 Abs. 2 Z 1, 3 und 4, sowie 6 bis 8 oder § 34 Abs. 2 aufgezählten Gründe vorliegt, oder“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VBG §30" --gericht Justiz` und `"VBG §30a"` (0 Treffer). VwGH und VfGH nicht abgefragt.

* **OGH RS0114931 (8 ObA 210/00s u. a.), zu § 30 Abs 6:** Nur die im Gesetz genannten Posten (Grundausbildung, Vertretung, Bezüge ohne Reisegebühren) bleiben außer Betracht; ob die Ausbildung bei anderen Arbeitgebern verwendbar ist, spielt keine Rolle; ersetzt werden nur tatsächlich aufgewendete Kosten.
* **OGH RS0114930 (8 ObA 210/00s u. a.):** Die vereinbarte Bindungsfrist läuft ab Ende der Ausbildung. Für die gesetzliche Abschmelzung sagt das der Text selbst (Eingabe in vollendeten Monaten seit dem Ende der Ausbildung).

## Spannungen

* **Wortlaut:** § 30 Abs 5 Satz 1 nennt „Kündigung (§ 32)“; § 32 regelt nur die Kündigung durch den Dienstgeber. Dass auch die Kündigung durch die Bediensteten die Pflicht auslöst, ist die Lesart des Modells (der Zweck der Bestimmung und die Ausnahme Z 1 sprechen dafür).

## Befunde

* Wer nach Ausbildungskosten im Wert von höchstens sechs Referenzbeträgen ausscheidet, ersetzt nichts (`vbg_kleine_ausbildungskosten`).
* Bei einer Kündigung durch den Dienstgeber wegen Bedarfsmangels, mangelnder gesundheitlicher Eignung oder Handlungsunfähigkeit entfällt der Ersatz (`vbg_ausbildungskosten_ausnahme_dienstgeber`).

## Annahmen

* Die Kündigung durch die Bediensteten zählt zur Kündigung im Sinn des Abs 5 (siehe Spannungen).
* „Vorzeitige Auflösung“ umfasst Entlassung, Austritt und die Auflösung nach § 34 Abs 3 und 4.
* Bei einem Austritt aus einem anderen wichtigen Grund als den beiden in § 34 Abs 5 genannten sagt Z 2 nichts: offen.
* Abgerundet auf ganze Cent; das Gesetz nennt keine Rundung.

## Mutation

`tools/mutiere.py` (2. Jänner 2027): 72 Mutanten, 63 gültig, alle getötet; 9 ungültig. Jeder Satz hat einen brechenden Mutanten; `muster`
ist Beispieldaten und nicht mutiert.

## Nicht modelliert

Die Höhe des Referenzbetrags (Eingabe; `GehG.Gehaltsschema.referenzbetrag` liefert ihn aus dem Gehalt A 2 Stufe 8), das Zeugnis (`VBG.Aufloesung`), die Durchsetzung und Verjährung des Ersatzanspruchs.

@nicht-modelliert p30/abs1/satz1, p30/abs1/z1, p30/abs1/z2, p30/abs1/z3, p30/abs1/z4, p30/abs1/z5, p30/abs1/z6, p30/abs1/z7, p30/abs1/z8, p30/abs1/z9, p30/abs2, p30/abs3/satz1, p30/abs3/satz2, p30/abs4: rechnet `VBG.Aufloesung`.
@nicht-modelliert p30/abs6a: Die Feststellung und Bekanntgabe am Ende der Ausbildung hat im Text keine Rechtsfolge für den Ersatz; unterbleibt sie, sagt das Gesetz nicht, was gilt.
@nicht-modelliert p30a/abs1/s1/satz3: Neben der Konventionalstrafe sind Erfüllung und Ersatz weiteren Schadens ausgeschlossen; das Modell rechnet nur die Strafe.
@nicht-modelliert p30a/abs1/z1, p30a/abs1/z2: siehe `pruefeFolgetaetigkeit` (dort als Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 30a VBG (Ersatz der Ausbildungskosten, Folgebeschäftigung), OGH RS0114931 | `vbg_kleine_ausbildungskosten`, `vbg_ausbildungskosten_ausnahme_dienstgeber`, `vbg_ausbildungskosten_nach_48_monaten`, `vbg_folgebeschaeftigung_strafe`

namespace AustrianLawLean.VBG.Ausbildungskosten

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-! ## Ausbildungskosten (§ 30 Abs 5 bis 8) -/

/-- Wodurch das Dienstverhältnis endet, soweit es für den Ersatz zählt. -/
inductive Ende where
  | einvernehmlich
  /-- Entlassung oder Auflösung nach § 34 Abs 3 oder 4. -/
  | entlassung
  /-- Austritt aus den in § 34 Abs 5 genannten Gründen (Dienstunfähigkeit, Gesundheitsschaden). -/
  | austrittAusAbs5Grund
  /-- Austritt aus einem anderen wichtigen Grund. -/
  | austrittAndererWichtigerGrund
  | austrittOhneGrund
  /-- Kündigung durch den Dienstgeber; `schonend` gilt für die Gründe des § 32 Abs 2 Z 2 und 5 und Abs 4. -/
  | kuendigungDienstgeber (schonend : Bool)
  | kuendigungBedienstete
  /-- Tod, Zeitablauf, Übernahme in ein anderes Bundesdienstverhältnis, Gerichtsmitglied: im Satz 1 nicht genannt. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 30 Abs 5 Satz 1 und Z 1, 2: Besteht die Ersatzpflicht dem Grunde nach (ohne die Betragsgrenze der Z 3)?
    @key p30/abs5/satz1 @key p30/abs5/z1 @key p30/abs5/z2 -/
def ersatzpflicht : Ende → Wertung
  | .einvernehmlich => .ja
  | .entlassung => .ja
  | .austrittAusAbs5Grund => .nein
  | .austrittAndererWichtigerGrund => .offen
  | .austrittOhneGrund => .ja
  | .kuendigungDienstgeber schonend => .ofBool (!schonend)
  | .kuendigungBedienstete => .ja
  | .sonst => .nein

/-- Befund: Bei einer Dienstgeberkündigung aus den Gründen Gesundheit, Handlungsunfähigkeit oder Bedarfsmangel entfällt der Ersatz. -/
theorem vbg_ausbildungskosten_ausnahme_dienstgeber : ersatzpflicht (.kuendigungDienstgeber true) = .nein := by decide

example : ersatzpflicht .einvernehmlich = .ja ∧ ersatzpflicht .entlassung = .ja ∧ ersatzpflicht .austrittAusAbs5Grund = .nein ∧
    ersatzpflicht .austrittAndererWichtigerGrund = .offen ∧ ersatzpflicht .austrittOhneGrund = .ja ∧
    ersatzpflicht (.kuendigungDienstgeber false) = .ja ∧ ersatzpflicht .kuendigungBedienstete = .ja ∧ ersatzpflicht .sonst = .nein := by decide

/-- § 30 Abs 7: Die vollendeten Monate für die Abschmelzung: die Monate seit dem Ende der Ausbildung ohne Karenzurlaube, ausgenommen Karenzen nach
    MSchG oder VKG (diese zählen mit).
    @key p30/abs7 -/
def reduktionsmonate (monateSeitAusbildungsende sonstigeKarenzmonate : Nat) : Nat :=
  monateSeitAusbildungsende - sonstigeKarenzmonate

example : reduktionsmonate 24 6 = 18 ∧ reduktionsmonate 3 5 = 0 := by decide

/-- § 30 Abs 5 und 6: Der zu ersetzende Betrag in Cent. `kosten` sind die nach Abs 6 ermittelten Ausbildungskosten
    (`BDG.Aufloesung.ausbildungskosten`), `referenzbetrag` der Referenzbetrag nach § 3 Abs 4 GehG in Cent, `monate` die nach Abs 7 gezählten
    vollendeten Monate (`reduktionsmonate`). `none`, wenn die Ersatzpflicht dem Grunde nach offen ist.
    @key p30/abs5/satz2 @key p30/abs5/satz3 @key p30/abs5/z3 @key p30/abs6/satz1 @key p30/abs6/z1 @key p30/abs6/z2 @key p30/abs6/z3 @key p30/abs6/s1 -/
def ersatz (e : Ende) (gesamt grundausbildung vertretung bezuege referenzbetrag monate : Nat) (pilot : Bool) : Option Nat :=
  let kosten := BDG.Aufloesung.ausbildungskosten gesamt grundausbildung vertretung bezuege
  match ersatzpflicht e with
  | .nein => some 0
  | .offen => if kosten ≤ 6 * referenzbetrag then some 0 else none
  | .ja => some (if kosten ≤ 6 * referenzbetrag then 0 else BDG.Aufloesung.restbetrag kosten (if pilot then 96 else 48) monate)

/-- Befund: Ausbildungskosten bis zum Sechsfachen des Referenzbetrags sind nie zu ersetzen. -/
theorem vbg_kleine_ausbildungskosten (e : Ende) (g a v b r m : Nat) (p : Bool)
    (h : BDG.Aufloesung.ausbildungskosten g a v b ≤ 6 * r) : ersatz e g a v b r m p = some 0 := by
  unfold ersatz
  cases ersatzpflicht e <;> simp [h]

/-- Befund: Nach 48 vollendeten Monaten (Pilotinnen und Piloten: 96) ist nichts mehr zu ersetzen; Referenzbetrag 3 522,35 Euro, Kosten 50 000 Euro. -/
theorem vbg_ausbildungskosten_nach_48_monaten :
    ersatz .kuendigungBedienstete 5000000 0 0 0 352235 48 false = some 0 ∧
    ersatz .kuendigungBedienstete 5000000 0 0 0 352235 47 false = some 104166 ∧
    ersatz .kuendigungBedienstete 5000000 0 0 0 352235 48 true = some 2500000 ∧
    ersatz .einvernehmlich 5000000 0 0 0 352235 12 false = some 3750000 := by
  decide

example : ersatz .austrittAndererWichtigerGrund 5000000 0 0 0 352235 0 false = none ∧
    ersatz .austrittAndererWichtigerGrund 2000000 0 0 0 352235 0 false = some 0 ∧
    ersatz .sonst 5000000 0 0 0 352235 0 false = some 0 ∧
    ersatz .einvernehmlich 2113410 0 0 0 352235 0 false = some 0 ∧
    ersatz .einvernehmlich 2113411 0 0 0 352235 0 false = some 2113411 ∧
    ersatz .einvernehmlich 6000000 1000000 500000 1500000 352235 0 false = some 3000000 := by decide

/-- § 30 Abs 8: Muss die oder der Vertragsbedienstete beim Ende die beabsichtigte Pension bekannt geben? Wenn sie im Zusammenhang mit dem Ende zeitnah
    eine Leistung der gesetzlichen Pensionsversicherung aus Alter oder geminderter Arbeitsfähigkeit beziehen will oder schon bezieht.
    @key p30/abs8 -/
def pensionsmeldungPflicht (beziehtAlterOderInvaliditaet beabsichtigtZeitnah : Bool) : Bool :=
  beziehtAlterOderInvaliditaet || beabsichtigtZeitnah

example : pensionsmeldungPflicht true false = true ∧ pensionsmeldungPflicht false true = true ∧ pensionsmeldungPflicht false false = false := by
  decide

/-! ## Folgebeschäftigung (§ 30a) -/

/-- Die Ausnahmen des § 30a Abs 2. -/
inductive Ausnahme where
  | fortkommenErschwert
  | geringesEntgelt
  | anlassDurchDienstgeber
  | loesungOhneVorwurf
  | ablaufDerBefristung
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung. -/
inductive Folgetaetigkeit where
  | nichtErfasst
  | ausgenommen (a : Ausnahme)
  | verboten (konventionalstrafe : Nat)
  | offen
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 30a. `entgeltLetzterMonat` (Ausnahme Z 2) und `monatsentgeltLetzterMonat` (Strafe) sind verschiedene Größen. -/
structure Lage where
  ende : Datum
  taetigkeitAm : Datum
  /-- Der Rechtsträger unterliegt der Kontrolle des Rechnungshofes, eines Landesrechnungshofes oder einer vergleichbaren Einrichtung. -/
  rechtstraegerKontrolliert : Bool
  /-- Die dienstlichen Entscheidungen der letzten zwölf Monate hatten maßgeblichen Einfluss auf seine Rechtsposition. -/
  massgeblicherEinfluss : Wertung
  vertrauenBeeintraechtigt : Wertung
  fortkommenUnbillig : Wertung
  entgeltLetzterMonat : Nat
  monatsentgeltLetzterMonat : Nat
  /-- Der Dienstgeber hat schuldhaft Anlass zur vorzeitigen Auflösung oder Kündigung gegeben. -/
  anlassDurchDienstgeber : Wertung
  /-- Der Dienstgeber hat gelöst; `some true`: ein Grund nach § 32 Abs 2 Z 1, 3, 4, 6 bis 8 oder § 34 Abs 2 lag vor. -/
  loesungDurchDienstgeber : Option Bool
  /-- Das Dienstverhältnis endet nach § 30 Abs 1 Z 8 (Zeitablauf). -/
  befristungAbgelaufen : Bool

/-- § 30a Abs 1 und 2: Ist die Tätigkeit in den sechs Monaten nach dem Ende verboten? `hbgTag` ist die tägliche Höchstbeitragsgrundlage nach
    § 45 ASVG in Cent.
    @key p30a/abs1/satz1 @key p30a/abs1/s1/satz1 @key p30a/abs1/s1/satz2 @key p30a/abs2/satz1 @key p30a/abs2/z1 @key p30a/abs2/z2 @key p30a/abs2/z3 @key p30a/abs2/z4 @key p30a/abs2/z5 -/
def pruefeFolgetaetigkeit (hbgTag : Nat) (l : Lage) : Folgetaetigkeit :=
  let tatbestand := Wertung.und (.ofBool (BDG.Aufloesung.inWartefrist l.ende l.taetigkeitAm && !l.rechtstraegerKontrolliert))
    (.und l.massgeblicherEinfluss l.vertrauenBeeintraechtigt)
  if tatbestand = .nein then .nichtErfasst
  else if l.befristungAbgelaufen then .ausgenommen .ablaufDerBefristung
  else if l.entgeltLetzterMonat ≤ 20 * hbgTag then .ausgenommen .geringesEntgelt
  else if l.loesungDurchDienstgeber == some false then .ausgenommen .loesungOhneVorwurf
  else if l.fortkommenUnbillig = .ja then .ausgenommen .fortkommenErschwert
  else if l.anlassDurchDienstgeber = .ja then .ausgenommen .anlassDurchDienstgeber
  else if l.fortkommenUnbillig = .offen ∨ l.anlassDurchDienstgeber = .offen ∨ tatbestand = .offen then .offen
  else .verboten (3 * l.monatsentgeltLetzterMonat)

/-- Ein Muster: Ende am 31. 8. 2026, Tätigkeit am 15. 11. 2026, Einfluss und Beeinträchtigung bejaht, Entgelt 6 000 Euro. -/
def muster : Lage :=
  { ende := ⟨2026, 8, 31⟩, taetigkeitAm := ⟨2026, 11, 15⟩, rechtstraegerKontrolliert := false, massgeblicherEinfluss := .ja,
    vertrauenBeeintraechtigt := .ja, fortkommenUnbillig := .nein, entgeltLetzterMonat := 600000, monatsentgeltLetzterMonat := 500000,
    anlassDurchDienstgeber := .nein, loesungDurchDienstgeber := none, befristungAbgelaufen := false }

/-- Befund: Wer nach dem Ende in die geschützte Lage gerät, schuldet das Dreifache des Monatsentgelts (hier 15 000 Euro). -/
theorem vbg_folgebeschaeftigung_strafe :
    pruefeFolgetaetigkeit 24700 muster = .verboten 1500000 ∧
    pruefeFolgetaetigkeit 24700 { muster with entgeltLetzterMonat := 494000 } = .ausgenommen .geringesEntgelt ∧
    pruefeFolgetaetigkeit 24700 { muster with entgeltLetzterMonat := 494001 } = .verboten 1500000 := by
  decide

example : pruefeFolgetaetigkeit 24700 { muster with taetigkeitAm := ⟨2027, 3, 1⟩ } = .nichtErfasst ∧
    pruefeFolgetaetigkeit 24700 { muster with rechtstraegerKontrolliert := true } = .nichtErfasst ∧
    pruefeFolgetaetigkeit 24700 { muster with massgeblicherEinfluss := .nein } = .nichtErfasst ∧
    pruefeFolgetaetigkeit 24700 { muster with vertrauenBeeintraechtigt := .nein } = .nichtErfasst ∧
    pruefeFolgetaetigkeit 24700 { muster with massgeblicherEinfluss := .offen } = .offen ∧
    pruefeFolgetaetigkeit 24700 { muster with befristungAbgelaufen := true } = .ausgenommen .ablaufDerBefristung ∧
    pruefeFolgetaetigkeit 24700 { muster with loesungDurchDienstgeber := some false } = .ausgenommen .loesungOhneVorwurf ∧
    pruefeFolgetaetigkeit 24700 { muster with loesungDurchDienstgeber := some true } = .verboten 1500000 ∧
    pruefeFolgetaetigkeit 24700 { muster with fortkommenUnbillig := .ja } = .ausgenommen .fortkommenErschwert ∧
    pruefeFolgetaetigkeit 24700 { muster with fortkommenUnbillig := .offen } = .offen ∧
    pruefeFolgetaetigkeit 24700 { muster with anlassDurchDienstgeber := .ja } = .ausgenommen .anlassDurchDienstgeber ∧
    pruefeFolgetaetigkeit 24700 { muster with anlassDurchDienstgeber := .offen } = .offen := by decide

/-- § 30a Abs 3: Die Unterrichtung über Abs 1 und 2 im Zuge der Beendigung muss schriftlich und nachweislich sein; eine Rechtsfolge des
    Unterbleibens nennt der Text nicht.
    @key p30a/abs3 -/
def unterrichtungOrdnungsgemaess (schriftlich nachweislich : Bool) : Bool := schriftlich && nachweislich

example : unterrichtungOrdnungsgemaess true true = true ∧ unterrichtungOrdnungsgemaess true false = false ∧
    unterrichtungOrdnungsgemaess false true = false := by decide

end AustrianLawLean.VBG.Ausbildungskosten
