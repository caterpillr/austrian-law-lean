import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ADBG.GrenzmengenDaten
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ADBG.Uebergang

/-!
# Anti-Doping: Grenzmenge beim Besitz (§ 28 Abs 2 ADBG 2021 und 2027), mit Anlage 1 der Grenzmengenverordnung 2015

Fassung: RIS, Anti-Doping-Bundesgesetz 2021 (Gesetzesnummer `20011421`), geltende Fassung am 29. Dezember 2026.
§ 28 (`NOR40271030`, Fassung ab 25. Juli 2025; davor `NOR40229477`, 1. Jänner 2021 bis 24. Juli 2025). Die Absätze 1 bis 6 lauten in beiden
Fassungen gleich. § 28 Abs 7 in der Fassung des Informationsfreiheits-Anpassungsgesetzes
(BGBl. I Nr. 50/2025, in Kraft mit dem Tag nach der Kundmachung). Übergangsbestimmungen § 36.

Anti-Doping-Grenzmengenverordnung 2015 (Gesetzesnummer `20009052`), § 1 (`NOR40167435`) und Anlage 1 (`NOR40167437`),
Daten in `ADBG/GrenzmengenDaten.lean`.

## Geltungsbeginn

Die Verordnung gilt seit 1. Jänner 2015. § 28 gilt in der jetzigen Fassung seit 25. Juli 2025; BGBl. I Nr. 50/2025 hat in § 28 nur Abs 7 geändert (§ 35 Abs 3), und dort nur die Bezeichnung der zuständigen Ministerinnen und Minister. Ob der Besitz vor 2015 nach einer anderen Verordnung zu prüfen wäre (Grenzmengenverordnung 2010, außer Kraft mit Ablauf des 31. Dezember 2014), ist hier nicht modelliert: Das Modell gibt für Fälle davor nichts an.

## ADBG 2027 (ab 1. Jänner 2027)

§ 28 Abs 2 (BGBl. I Nr. 132/2026, Kundmachung, kursiv): *Ebenso ist zu bestrafen, wer in der Verbotsliste genannte anabole Wirkstoffe, Peptidhormone, Wachstumsfaktoren, verwandte Substanzen und Mimetika, Hormone und Stoffwechsel-Modulatoren in einer die Grenzmenge (Abs. 7) übersteigenden Menge mit dem Vorsatz besitzt, dass sie zu Zwecken des Dopings im Zusammenhang mit jeglicher sportlichen Aktivität in Verkehr gesetzt oder bei Sportlerinnen und Sportlern oder anderen angewendet werden.* Gegenüber dem ADBG 2021 fehlt das Wort „vorschriftswidrig“. Für Taten ab 2027 hängt das Ergebnis deshalb nicht von der Eingabe `vorschriftswidrig` ab; für Taten bis 2026 gilt das alte, für den Täter günstigere Recht (§§ 1, 61 StGB). Ob die Verordnung von 2015 nach dem Außerkrafttreten des ADBG 2021 weitergilt, ist weiter die Eingabe `verordnungGilt`.

## Was der Text sagt

§ 28 Abs 2: Ebenso ist zu bestrafen, wer „in der Verbotsliste genannte anabole Substanzen, Peptidhormone, Wachstumsfaktoren, verwandte Substanzen und Mimetika, Hormone und Stoffwechsel-Modulatoren vorschriftswidrig in einer die Grenzmenge (Abs. 7) übersteigenden Menge mit dem Vorsatz besitzt, dass sie zu Zwecken des Dopings im Zusammenhang mit jeglicher sportlichen Aktivität in Verkehr gesetzt oder bei Sportlerinnen und Sportlern oder anderen angewendet werden.“

§ 28 Abs 7 (Satz 1): Die Grenzmenge ist „die Untergrenze jener Menge …, die geeignet ist, in großem Ausmaß eine Gefahr für das Leben oder die Gesundheit von Menschen herbeizuführen (Grenzmenge)“, bezogen auf die Reinsubstanz des Wirkstoffes. Festgesetzt wird sie mit Verordnung.

§ 28 Abs 6: Nach Abs 1 bis 5 ist der Täter nur zu bestrafen, wenn die Tat nicht nach anderen Bestimmungen mit strengerer Strafe bedroht ist.

## Annahmen (Lesarten)

* **Ein Stoff:** `nein` gilt nur für den einen eingegebenen Stoff. Ob mehrere Stoffe zusammengerechnet werden, sagen weder § 28 noch die Verordnung.
* **Übersteigen:** „übersteigende Menge“ heißt strikt mehr als die Grenzmenge. Genau die Grenzmenge erreicht sie nicht.
* **Vorschriftswidrig:** Eingabe (Tatfrage). Ist der Besitz erlaubt, scheidet Abs 2 aus.
* **Verbotsliste:** Eingabe (Tatsache): Der Stoff gehört zu den in der Verbotsliste genannten Gruppen. Ist er es nicht, scheidet Abs 2 aus.
* **Mengen je Stoff:** Die Menge ist die Reinsubstanz des Wirkstoffes (§ 28 Abs 7). Die Eingabe muss in der Einheit der Anlage kommen (Mikrogramm oder IE). Ein Umrechnen von Ester oder Zubereitung ist Sache des Aufrufers (Anlage 1, Gruppe 1.1.a: Ester auf die freie Verbindung).
* **Stichtag 2027:** Der Tattag entscheidet zwischen den beiden Wortlauten.
* **Stichtag:** Für Taten vor 1. Jänner 2021 gibt das Modell `offen`: dann gilt das ADBG 2007, dessen Wortlaut hier nicht gelesen ist.
* **Verordnung gilt:** Die Verordnung von 2015 nennt in § 1 „die Grenzmenge … nach § 22a Abs. 7 des Anti-Doping-Bundesgesetzes 2007“. Dieses Gesetz ist mit Ablauf des 31. Dezember 2020 außer Kraft getreten (§ 35 Abs 1 ADBG 2021). § 22a Abs 7 gibt es im ADBG 2021 nicht; das richtige Ziel ist § 28 Abs 7. Ob die Verordnung auf dieser Grundlage weitergilt, ist eine Lesart, die der Aufrufer als Eingabe `verordnungGilt` setzt. Voreinstellung: `offen`. Das RIS führt die Verordnung als geltend, und § 36 enthält keine Regel dazu. Das Modell rechnet nur, wenn die Eingabe `ja` ist.
* **Auffangzeile:** „Andere exogene anabol-androgen wirkende Steroide 100 mg“ gilt für nicht genannte exogene anabol-androgene Steroide. Ob ein Stoff dieser Gruppe angehört, ist nicht als Eingabe modelliert; das Modell nennt nur namentlich genannte Stoffe. Für einen nicht genannten Stoff ist das Ergebnis `nichtGeregelt` (nicht „nein“), auch wenn die Auffangzeile gelten könnte.
* **Vorsatz:** Eingabe (Wertung) für den ganzen Vorsatz: Die Person weiß vom Besitz und von der übersteigenden Menge (oder hält sie ernstlich für möglich und findet sich damit ab, § 5 Abs 1 und § 7 Abs 1 StGB), und sie will das Mittel in Verkehr setzen oder anwenden. Fehlt ein Teil, ist die Eingabe `nein`; steht ein Teil nicht fest, `offen`.
* **Anwendung bei sich selbst:** § 28 Abs 2 nennt die Anwendung „bei Sportlerinnen und Sportlern oder anderen“. Ob darunter fällt, wer das Mittel als Sportler nur selbst nehmen will, sagt der Wortlaut nicht ausdrücklich; dann ist der Vorsatz `offen` einzugeben.
* **Strengere Strafe:** Eingabe (Wertung, § 28 Abs 6).

## Rechtsprechung

Gesucht am 29. Dezember 2026 nach dem Titel „Anti-Doping-Bundesgesetz“ in Vwgh, Lvwg und Vfgh: kein Rechtssatz zu diesem Gesetz im RIS. In der Justiz ergaben am selben Tag die Suche nach der Norm § 28 Abs 2 ADBG (Strafsachen) und die Suche nach den Suchworten „Anti-Doping-Bundesgesetz“ (Rechtssätze, Strafsachen) keinen Treffer; damit bleibt die Auslegung von „Vorsatz“ und „Grenzmenge“ offen.

## Befunde

* Bei der Grenzmenge selbst heißt Gleichheit „nicht übersteigend“: Eine Menge von genau 67 000 Mikrogramm Testosteron in Pflasterform ist nicht über der Grenzmenge (Satz `pflaster_gleich_nicht_ueberschritten`).
* Fehlt der Stoff in der Anlage, bleibt das Ergebnis `nichtGeregelt`. Daraus folgt nichts Negatives: Schweigen des Textes ist kein „nein“ (Satz `unbekannt_nicht_nein`).
* Abs 2 verlangt den Vorsatz, dass die Substanzen zu Zwecken des Dopings im Zusammenhang mit jeglicher sportlichen Aktivität in Verkehr gesetzt oder angewendet werden. Ohne ihn ist das Ergebnis `nein` für Abs 2 (Satz `ohne_vorsatz_nein`); andere Tatbestände, etwa Abs 1 oder Abs 3 bis 5, sind nicht geprüft.

## Nicht modelliert

* Rechtfertigung und Schuld: nicht geprüft; `ja` heißt nur, dass Abs 2 samt Vorsatz erfüllt ist.
* § 28 Abs 1 (Inverkehrsetzen, Anwenden, Blutdoping, Gendoping), Abs 3 bis 5 (Schwerfälle): nicht Gegenstand dieses Moduls.
* Die Verordnung 2010 vor 2015 und ihr Verhältnis zur Tat vor 2015: nicht geprüft.
* Ester-Umrechnung und Zubereitungen außer Pflaster und Depot: Eingabe des Aufrufers, nicht im Modell.
* Klassenzeilen der Anlage (etwa SARMs oder IGF-1 Analoga) treffen nur den Klassennamen; ein einzelner Wirkstoff ergibt `nichtGeregelt`, ebenso ein Pflaster mit Prasteron oder Tetracosactid.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ADBG.Grenzmengen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ADBG.GrenzmengenDaten

/-- Ergebnis des Vergleichs mit der Anlage: die Menge übersteigt die Grenzmenge, übersteigt sie nicht, oder die Anlage kennt
    den Stoff nicht (bzw. nicht in dieser Einheit). -/
inductive Ergebnis where
  | ueberschritten
  | nichtUeberschritten
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Zeile der Anlage für Stoff und Form. Auffangzeilen werden nicht nach dem Namen gefunden. -/
def suche (name : String) (form : Form) : Option Eintrag :=
  eintraege.find? fun e =>
    !e.auffang && e.name == name && (e.form == .alle || e.form == form)

/-- Vergleich mit der Grenzmenge: strikt mehr als die Grenzmenge übersteigt sie (§ 28 Abs 2). -/
def pruefe (name : String) (form : Form) (einheit : Einheit) (menge : Nat) : Ergebnis :=
  match suche name form with
  | none => .nichtGeregelt
  | some e =>
    if e.einheit != einheit then .nichtGeregelt
    else if menge > e.menge then .ueberschritten
    else .nichtUeberschritten

/-- Beginn der Fassung des § 28 Abs 2 (ADBG 2021, § 35 Abs 1; ab 2027 ADBG 2027). Für Taten davor gilt das ADBG 2007, nicht modelliert. -/
def fassungBeginn : Datum := { jahr := 2021, monat := 1, tag := 1 }

/-- Besitz in einer die Grenzmenge übersteigenden Menge, § 28 Abs 2 (nur dieser Absatz). Der Stichtag ist der Tag der Tat.
    Die Eingaben: `vorschriftswidrig` (Tatfrage, nur für Taten bis 2026), `inVerbotsliste` (Tatsache), `vorsatz` (der ganze Vorsatz: Besitz,
    Menge und Verwendungszweck, siehe Kopf), `strengerAndere` (§ 28 Abs 6),
    `verordnungGilt` (Lesart, siehe Kopf). Ergebnis `ja` heißt: Abs 2 ist erfüllt; `nein`: Abs 2 scheidet aus;
    `offen`: die Lage hängt an einer offenen Frage. -/
def besitzStrafbar (stichtag : Datum) (name : String) (form : Form) (einheit : Einheit) (menge : Nat)
    (vorschriftswidrig inVerbotsliste : Bool) (vorsatz strengerAndere verordnungGilt : Wertung) : Wertung :=
  if Datum.lt stichtag fassungBeginn then offen
  else if !Uebergang.neuesRecht stichtag && vorschriftswidrig = false then nein
  else if inVerbotsliste = false then nein
  else if vorsatz = nein then nein
  else if strengerAndere = ja then nein
  else if verordnungGilt ≠ ja then offen
  else match pruefe name form einheit menge with
    | .nichtUeberschritten => nein
    | .nichtGeregelt => offen
    | .ueberschritten => if vorsatz = ja ∧ strengerAndere = nein then ja else offen

/-! ## Sätze -/

/-- Gleichheit ist nicht Übersteigen: 67 000 Mikrogramm Testosteron im Pflaster liegen genau auf der Grenzmenge. -/
theorem pflaster_gleich_nicht_ueberschritten :
    pruefe "Testosteron" .pflaster .mikrogramm 67000 = .nichtUeberschritten := by
  decide

/-- Ein Mikrogramm mehr übersteigt die Grenzmenge. -/
theorem pflaster_ein_mehr_ueberschritten :
    pruefe "Testosteron" .pflaster .mikrogramm 67001 = .ueberschritten := by
  decide

/-- Unbekannter Stoff: kein „nein“, sondern nicht geregelt. -/
theorem unbekannt_nicht_nein :
    pruefe "Wirkstoff X" .alle .mikrogramm 1 = .nichtGeregelt := by
  decide

/-- Die Auffangzeile trifft keinen namentlich genannten Stoff. -/
theorem auffang_nicht_nach_name :
    pruefe "Andere exogene anabol-androgen wirkende Steroide" .alle .mikrogramm 1 = .nichtGeregelt := by
  decide

/-- Einheit falsch (Mikrogramm statt IE bei Insulin): nicht geregelt. -/
theorem insulin_einheit_nicht_geregelt :
    pruefe "Insuline" .alle .mikrogramm 401 = .nichtGeregelt := by
  decide

/-- Insulin über 400 IE: übersteigend. -/
theorem insulin_ueberschritten :
    pruefe "Insuline" .alle .ie 401 = .ueberschritten := by
  decide

/-- Zeranol: 4,5 mg sind 4 500 Mikrogramm; 4 501 übersteigt. -/
example : pruefe "Zeranol" .alle .mikrogramm 4501 = .ueberschritten := by
  decide

/-- Tat vor 1. Jänner 2021: das ADBG 2007 gilt, dieses Modell gibt `offen`. -/
example :
    besitzStrafbar ⟨2020, 12, 31⟩ "Testosteron" .pflaster .mikrogramm 80000 true true ja nein ja = offen ∧
    besitzStrafbar ⟨2020, 12, 31⟩ "Testosteron" .pflaster .mikrogramm 80000 false false ja nein ja = offen := by
  decide

/-- Erlaubter Besitz mit Dopingvorsatz: am 31. Dezember 2026 scheidet Abs 2 aus, ab 1. Jänner 2027 zählt das Wort „vorschriftswidrig“ nicht mehr. -/
theorem vorschriftswidrig_ab_2027_unerheblich (menge : Nat) (v a b : Wertung) (l : Bool) :
    besitzStrafbar ⟨2027, 1, 1⟩ "Testosteron" .pflaster .mikrogramm menge false l v a b =
      besitzStrafbar ⟨2027, 1, 1⟩ "Testosteron" .pflaster .mikrogramm menge true l v a b := by
  simp [besitzStrafbar, Uebergang.neuesRecht, Uebergang.inkraft2027, Datum.le, Datum.lt, fassungBeginn]

example : besitzStrafbar ⟨2026, 12, 31⟩ "Testosteron" .pflaster .mikrogramm 67001 false true ja nein ja = nein ∧
    besitzStrafbar ⟨2027, 1, 1⟩ "Testosteron" .pflaster .mikrogramm 67001 false true ja nein ja = ja := by
  decide

/-- Ohne Vorsatz scheidet Abs 2 aus (`nein`), auch bei übersteigender Menge. -/
theorem ohne_vorsatz_nein :
    besitzStrafbar ⟨2025, 1, 1⟩ "Testosteron" .pflaster .mikrogramm 67001 true true nein nein ja = nein := by
  decide

/-- Mit Vorsatz, übersteigender Menge, keiner strengeren Strafe und geltender Verordnung: Abs 2 ist erfüllt. -/
example :
    besitzStrafbar ⟨2025, 1, 1⟩ "Testosteron" .pflaster .mikrogramm 67001 true true ja nein ja = ja := by
  decide

/-- Lesart der Verordnung offen: das Ergebnis bleibt offen, auch wenn alles andere erfüllt ist. -/
example :
    besitzStrafbar ⟨2025, 1, 1⟩ "Testosteron" .pflaster .mikrogramm 67001 true true ja nein offen = offen := by
  decide

/-- Feststehend schlägt offen: Mengen unter der Grenze geben `nein`, obwohl der Vorsatz offen ist. -/
example :
    besitzStrafbar ⟨2025, 1, 1⟩ "Testosteron" .pflaster .mikrogramm 67000 true true offen nein ja = nein := by
  decide

/-- Die Ausschlussgründe des § 28 Abs 2 je für sich, und eine nicht geregelte Einheit. -/
example :
    besitzStrafbar fassungBeginn "Testosteron" .pflaster .mikrogramm 67001 true true ja nein ja = ja ∧
    besitzStrafbar ⟨2025, 1, 1⟩ "Testosteron" .pflaster .mikrogramm 67001 true false ja nein ja = nein ∧
    besitzStrafbar ⟨2025, 1, 1⟩ "Testosteron" .pflaster .mikrogramm 67001 true true ja ja ja = nein ∧
    besitzStrafbar ⟨2025, 1, 1⟩ "Testosteron" .pflaster .mikrogramm 67001 true true ja offen ja = offen ∧
    besitzStrafbar ⟨2025, 1, 1⟩ "Insulin" .pflaster .mikrogramm 67001 true true ja nein ja = offen := by decide +kernel

end AustrianLawLean.ADBG.Grenzmengen
