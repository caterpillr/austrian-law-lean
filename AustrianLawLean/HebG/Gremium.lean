import AustrianLawLean.HebG.Pflichten

/-!
# Österreichisches Hebammengremium: Register, Hauptversammlung, Vorstand, Finanzen und Aufsicht (§§ 40, 42, 42a, 42b, 42e, 46, 47, 52, 53 HebG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Bundesgesetz über den Hebammenberuf (Hebammengesetz – HebG),
BGBl. Nr. 310/1994, Gesetzesnummer `10010804`. Dokumentnummern: § 40 (`NOR40203567`), § 42 (`NOR40203568`),
§ 42a (`NOR40243910`), § 42b (`NOR40150038`), § 42e (`NOR40099850`), § 46 (`NOR12137420`), § 47 (`NOR12137421`),
§ 52 (`NOR40031686`), § 53 (`NOR40029553`).

Zitate (am 26. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 40 Abs 3 HebG:** „Das Österreichische Hebammengremium hat alljährlich bis spätestens 30. Juni eines jeden Jahres dem
  Bundesministerium für Gesundheit, Sport und Konsumentenschutz Berichte sowie Vorschläge zur Behebung wahrgenommener Mängel
  zu erstatten.“
* **§ 42 Abs 4 HebG:** „Die Daten gemäß Abs. 2 sind bis zum Ablauf von zehn Jahren nach der Streichung aus dem Hebammenregister
  aufzubewahren.“
* **§ 42a Abs 6 HebG:** „Die berufliche Tätigkeit darf erst nach Erhalt der Bestätigung über die Eintragung in das
  Hebammenregister aufgenommen werden.“
* **§ 46 Abs 5 HebG:** „Die Hauptversammlung ist beschlußfähig, wenn außer der/dem Vorsitzenden mindestens ein Drittel der
  wahlberechtigten Mitglieder anwesend ist.“
* **§ 46 Abs 7 HebG:** „Über Verlangen von mindestens einem Viertel der Mitglieder ist innerhalb von vierzehn Tagen eine
  außerordentliche Hauptversammlung einzuberufen.“
* **§ 52 Abs 1 HebG:** „Der Gremialvorstand hat alljährlich bis längstens 15. November den Jahresvoranschlag für das folgende
  Kalenderjahr aufzustellen.“
* **§ 53 Abs 4 HebG:** „wenn sie ihre Befugnisse überschreiten, ihre Aufgaben vernachlässigen oder beschlussunfähig werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Modelliert ist die gelesene Fassung; die Funktionen mit Stichtag oder Datum geben für frühere Tage `none` (`registerdatumOeffentlich`
und `viertelVerlangt` rechnen ohne Datum): § 40 ab dem 25. Mai 2018, § 42 ab dem
25. Mai 2018, § 42a ab dem 25. Mai 2022, § 42b ab dem 1. Jänner 2014, § 42e ab dem 4. Juli 2008, §§ 46 und 47 ab dem
29. April 1994, § 52 ab dem 26. Juni 2002, § 53 ab dem 1. Jänner 2003 (Tage laut RIS bei den Dokumenten). § 62 Abs 5 nennt
das Inkrafttreten von § 53 Abs 4. Frühere Fassungen sind nicht modelliert.

* @nicht-modelliert 10010804/p42/abs3/satz2: Recht auf Einsicht in den öffentlichen Teil des Registers; ohne Voraussetzung.
* @nicht-modelliert 10010804/p46/abs7/satz2: Weitere Einberufungsberechtigte; reine Zuständigkeit.
* @nicht-modelliert 10010804/p53/abs4/satz2: Regierungskommissär bei Abberufung des Vorstands; Organisationsfolge ohne Zahl oder Frist.
* @nicht-modelliert 10010804/p53/abs4/satz3: Verweis auf § 49 Abs 6 für das abberufene Präsidium; dort `HebG.Wahl`.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 beim OGH (Justiz), VwGH und LVwG zu ‚HebG 1994 §‘ 42a, 46 und 52. Zu § 42a ein Treffer:
**LVwG Kärnten KLVwG-1025/11/2024, 15. 10. 2024** (ECLI:AT:LVWGKA:2024:KLVwG.1025.11.2024) über die neuerliche Eintragung
nach § 22 Abs 3; er betrifft die Vertrauenswürdigkeit, die im Modell eine Wertung ist.

## Befunde

* § 46 Abs 4 lässt die vorsitzende Person nur bei Stimmengleichheit mitstimmen. Ob sie bei der Zweidrittelmehrheit des
  Abs 6 zu den Anwesenden zählt, sagt der Text nicht; an der Grenze antwortet das Modell `offen` (`zweiDrittel`).

## Nicht modelliert

* § 40 Abs 1, 2 und 2a (Aufgaben und Wirkungsbereich), § 41 (Auskunfts- und Verständigungspflichten), § 42c
  (Änderungsmeldungen), § 43 (Pflichten und Rechte der Mitglieder), §§ 44, 45, 50, 50a (Satzung, Organe,
  Geschäftsstellen).
* § 46 Abs 2 (Delegiertenversammlung: Zahl und Wahl stehen in der Satzung), Abs 3, Abs 8 (Aufgaben).
* § 47 Abs 1, 3 und 4; § 51 (Geheimhaltung), § 53 Abs 1 bis 3 (Aufsicht, Genehmigung, Aufhebung), Abs 4 Satz 2 und 3
  (Regierungskommissär, Neuwahl des Präsidiums), § 53a (Weisungen).
* Die Schätzung und Eintreibung der Beiträge (§ 52 Abs 5 und 6).
* @nicht-modelliert 10010804/p40/abs1: Aufgabenbeschreibung.
* @nicht-modelliert 10010804/p40/abs2: Aufgabenkatalog.
* @nicht-modelliert 10010804/p40/abs2a: Zuordnung zum Wirkungsbereich.
* @nicht-modelliert 10010804/p42/abs1: Führung der Liste: Organisation.
* @nicht-modelliert 10010804/p42/abs2: Datenkatalog; öffentlich sind die Ziffern in `registerdatumOeffentlich`.
* @nicht-modelliert 10010804/p42a/abs1: Form der Anmeldung.
* @nicht-modelliert 10010804/p42a/abs5: Beglaubigte Übersetzung: Formvorschrift.
* @nicht-modelliert 10010804/p42a/abs8: Verständigung des Landeshauptmanns.
* @nicht-modelliert 10010804/p46/abs1: Zusammensetzung.
* @nicht-modelliert 10010804/p46/abs2: Delegiertenversammlung nach der Satzung.
* @nicht-modelliert 10010804/p46/abs3: Vorsitz.
* @nicht-modelliert 10010804/p46/abs8: Aufgabenkatalog.
* @nicht-modelliert 10010804/p47/abs1: Zusammensetzung.
* @nicht-modelliert 10010804/p47/abs3: Auffangzuständigkeit.
* @nicht-modelliert 10010804/p47/abs4: Geschäftsführender Ausschuss nach der Satzung.
* @nicht-modelliert 10010804/p52/abs3: Pflicht zur Einhebung ohne Betrag.
* @nicht-modelliert 10010804/p52/abs5: Beitragsbemessung nach der Beitragsordnung, Schätzung.
* @nicht-modelliert 10010804/p52/abs6: Vollstreckung.
* @nicht-modelliert 10010804/p53/abs1: Zuständigkeit der Aufsicht.
* @nicht-modelliert 10010804/p53/abs2: Genehmigungsvorbehalt ohne Frist.
* @nicht-modelliert 10010804/p53/abs3: Ermessen bei der Aufhebung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 42, 42a, 42b, 42e, 46, 47, 52, 53 HebG | `drittel_genau`, `zwei_drittel_ja`

namespace AustrianLawLean.HebG.Gremium

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)

/-! ## § 40 Abs 3 und § 52: Fristen des Gremiums -/

/-- § 40 Abs 3: Bericht an das Ministerium bis 30. Juni. Ein Ende an einem freien Tag lässt das Modell offen (*Lesart*).
@key 10010804/p40/abs3 -/
def berichtRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  abStichtag ⟨2018, 5, 25⟩ tag (Fristende.rechtzeitigMitOderOhneVerschiebung ⟨jahr, 6, 30⟩ tag)

/-- § 52 Abs 1: Voranschlag für `folgejahr` bis 15. November des Jahres davor.
@key 10010804/p52/abs1 -/
def voranschlagRechtzeitig (folgejahr : Nat) (tag : Datum) : Option Wertung :=
  abStichtag ⟨2002, 6, 26⟩ tag (Fristende.rechtzeitigMitOderOhneVerschiebung ⟨folgejahr - 1, 11, 15⟩ tag)

/-- § 52 Abs 2: Rechnungsabschluss für `rechnungsjahr` bis 30. April des Folgejahres an die Rechnungsprüfer.
@key 10010804/p52/abs2 -/
def abschlussRechtzeitig (rechnungsjahr : Nat) (tag : Datum) : Option Wertung :=
  abStichtag ⟨2002, 6, 26⟩ tag (Fristende.rechtzeitigMitOderOhneVerschiebung ⟨rechnungsjahr + 1, 4, 30⟩ tag)

/-- § 52 Abs 4 Z 1: Behält der Dienstgeber den Beitrag ein, führt er ihn spätestens bis zum 15. Tag nach Ablauf des
Kalendermonats ab. `none`: auch bei einem Monat, den es nicht gibt.
@key 10010804/p52/abs4 -/
def abfuhrRechtzeitig (jahr monat : Nat) (tag : Datum) : Option Wertung :=
  let ende : Datum := if monat = 12 then ⟨jahr + 1, 1, 15⟩ else ⟨jahr, monat + 1, 15⟩
  if monat = 0 ∨ 12 < monat then none
  else abStichtag ⟨2002, 6, 26⟩ tag (Fristende.rechtzeitigMitOderOhneVerschiebung ende tag)

example : berichtRechtzeitig 2026 ⟨2026, 6, 30⟩ = some .ja := by decide +kernel
example : berichtRechtzeitig 2026 ⟨2026, 7, 1⟩ = some .nein := by decide +kernel
/-- Der 15. November 2026 ist ein Sonntag. -/
example : voranschlagRechtzeitig 2027 ⟨2026, 11, 16⟩ = some .offen := by decide +kernel
example : voranschlagRechtzeitig 2027 ⟨2026, 11, 17⟩ = some .nein := by decide +kernel
example : abschlussRechtzeitig 2025 ⟨2026, 4, 30⟩ = some .ja := by decide +kernel
example : abschlussRechtzeitig 2025 ⟨2026, 5, 4⟩ = some .nein := by decide +kernel
example : abfuhrRechtzeitig 2026 12 ⟨2027, 1, 15⟩ = some .ja := by decide +kernel
example : abfuhrRechtzeitig 2026 6 ⟨2026, 7, 16⟩ = some .nein := by decide +kernel
example : abfuhrRechtzeitig 2026 13 ⟨2027, 1, 15⟩ = none := by decide +kernel
example : abfuhrRechtzeitig 2002 1 ⟨2002, 2, 15⟩ = none := by decide +kernel

/-! ## § 42 bis § 42e: Register -/

/-- § 42 Abs 3: Öffentlich sind die Daten der Ziffern 1 bis 3 und 9 bis 13 des Abs 2. `none`: Ziffer, die Abs 2 nicht hat.
@key 10010804/p42/abs3/satz1 -/
def registerdatumOeffentlich (ziffer : Nat) : Option Bool :=
  if ziffer = 0 ∨ 13 < ziffer then none else some (decide (ziffer ≤ 3 ∨ 9 ≤ ziffer))

example : registerdatumOeffentlich 3 = some true := by decide
example : registerdatumOeffentlich 4 = some false := by decide
example : registerdatumOeffentlich 8 = some false := by decide
example : registerdatumOeffentlich 9 = some true := by decide
example : registerdatumOeffentlich 14 = none := by decide

/-- § 42 Abs 4: aufzubewahren bis zum Ablauf von zehn Jahren nach der Streichung. `some true` innerhalb der zehn Jahre,
`none` danach (was dann gilt, sagt der Satz nicht) und für Tage vor der Streichung oder vor dem 25. Mai 2018.
@key 10010804/p42/abs4 -/
def aufzubewahren (streichung tag : Datum) : Option Bool :=
  if Datum.lt tag streichung || Datum.lt tag ⟨2018, 5, 25⟩ then none
  else if Datum.le tag (streichung.plusJahre 10) then some true else none

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem aufbewahrung_zehn_jahre (s t : Datum) (h1 : Datum.lt t s = false) (h2 : Datum.lt t ⟨2018, 5, 25⟩ = false)
    (h3 : Datum.le t (s.plusJahre 10) = true) : aufzubewahren s t = some true := by
  simp [aufzubewahren, h1, h2, h3]

example : aufzubewahren ⟨2020, 3, 2⟩ ⟨2030, 3, 2⟩ = some true :=
  aufbewahrung_zehn_jahre _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)
example : aufzubewahren ⟨2020, 3, 2⟩ ⟨2030, 3, 3⟩ = none := by decide +kernel
example : aufzubewahren ⟨2020, 3, 2⟩ ⟨2019, 3, 2⟩ = none := by decide +kernel

/-- § 42a Abs 3 und 4: Strafregisterbescheinigung und ärztliches Zeugnis dürfen bei der Anmeldung nicht älter als drei Monate
sein. *Lesart*: drei Monate ab dem Ausstellungstag; endet der Zeitraum an einem freien Tag, offen.
@key 10010804/p42a/abs3
@key 10010804/p42a/abs4 -/
def nachweisAktuell (ausgestellt anmeldung : Datum) : Option Wertung :=
  if Datum.lt anmeldung ausgestellt then none
  else abStichtag ⟨2022, 5, 25⟩ anmeldung
    (Fristende.rechtzeitigMitOderOhneVerschiebung (ausgestellt.plusMonate 3) anmeldung)

example : nachweisAktuell ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja := by decide +kernel
example : nachweisAktuell ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein := by decide +kernel
/-- Drei Monate ab dem 30. November 2025 enden am 28. Februar 2026, einem Samstag. -/
example : nachweisAktuell ⟨2025, 11, 30⟩ ⟨2026, 3, 2⟩ = some .offen := by decide +kernel
example : nachweisAktuell ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by decide +kernel

/-- § 42a Abs 7 (die Höchstfrist; ob daneben ‚ohne unnötigen Aufschub‘ erledigt wurde, prüft das Modell nicht): Erledigung spätestens innerhalb von vier Monaten (keine automatische Anerkennung, § 12 Abs 1
Z 4 und 5, Abs 2a), sonst innerhalb von drei Monaten nach vollständiger Vorlage.
@key 10010804/p42a/abs7 -/
def erledigungRechtzeitig (ohneAutomatischeAnerkennung : Bool) (vollstaendigAm tag : Datum) : Option Wertung :=
  abStichtag ⟨2022, 5, 25⟩ tag
    (Fristende.rechtzeitigMitOderOhneVerschiebung
      (vollstaendigAm.plusMonate (if ohneAutomatischeAnerkennung then 4 else 3)) tag)

example : erledigungRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = some .ja := by decide +kernel
example : erledigungRechtzeitig false ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = some .nein := by decide +kernel

/-- Voraussetzungen der Eintragung (§ 42a Abs 6 Satz 1) und der Versagung (§ 42b): § 10 Z 1 bis 4, und bei einem
Dienstverhältnis unter dem Ausländerbeschäftigungsgesetz auch dessen Voraussetzungen (§ 42a Abs 2). `ja`: eintragen, `nein`:
versagen. Die Anmeldung selbst und das Alter der Nachweise (`nachweisAktuell`) sind nicht Teil dieser Prüfung.
@key 10010804/p42a/abs2
@key 10010804/p42a/abs6/satz1 -/
def eintragung (stichtag : Datum) (handlungsfaehig geeignetUndVertrauenswuerdig qualifiziert sprachkundig : Wertung)
    (dienstverhaeltnisUnterAuslBG : Bool) (auslaenderbeschaeftigungErfuellt : Wertung) : Option Wertung :=
  abStichtag ⟨2022, 5, 25⟩ stichtag
    (Wertung.und handlungsfaehig (Wertung.und geeignetUndVertrauenswuerdig
      (Wertung.und qualifiziert (Wertung.und sprachkundig
        (if dienstverhaeltnisUnterAuslBG then auslaenderbeschaeftigungErfuellt else .ja)))))

/-- § 42b: Fehlt die Qualifikation, ist zu versagen, was auch immer sonst vorliegt.
@key 10010804/p42b -/
theorem ohne_qualifikation_versagen (s : Datum) (a b d e : Wertung) (u : Bool) (h : Datum.lt s ⟨2022, 5, 25⟩ = false) :
    eintragung s a b .nein d u e = some .nein := by
  unfold eintragung abStichtag
  rw [h]; cases a <;> cases b <;> rfl

example : eintragung ⟨2026, 12, 26⟩ .ja .ja .ja .ja true .ja = some .ja := by decide +kernel
example : eintragung ⟨2026, 12, 26⟩ .ja .offen .ja .ja true .ja = some .offen := by decide +kernel
example : eintragung ⟨2026, 12, 26⟩ .ja .ja .ja .ja false .nein = some .ja := by decide +kernel
example : eintragung ⟨2026, 12, 26⟩ .ja .ja .ja .ja true .nein = some .nein := by decide +kernel
example : eintragung ⟨2026, 12, 26⟩ .ja .ja .nein .ja true .ja = some .nein :=
  ohne_qualifikation_versagen _ _ _ _ _ _ (by decide +kernel)

/-- § 42a Abs 6 Satz 2: Die Tätigkeit beginnt erst nach Erhalt der Bestätigung. Ohne Bestätigung `nein`; mit ihr sagt der Satz
noch nicht, dass alles Übrige erfüllt ist (`offen`).
@key 10010804/p42a/abs6/satz2 -/
def darfAufnehmen (stichtag : Datum) (bestaetigungErhalten : Bool) : Option Wertung :=
  abStichtag ⟨2022, 5, 25⟩ stichtag (if bestaetigungErhalten then .offen else .nein)

example : darfAufnehmen ⟨2026, 12, 26⟩ false = some .nein := by decide +kernel
example : darfAufnehmen ⟨2026, 12, 26⟩ true = some .offen := by decide +kernel

inductive Mitgliedschaft where
  | ordentlich
  /-- § 42e Abs 2: auf Wunsch außerordentliches Mitglied nach Verzicht -/
  | ausserordentlichMoeglich
  deriving DecidableEq

/-- § 42e: `none`: weder das eine noch das andere (dazu sagt § 42e nichts).
@key 10010804/p42e -/
def mitgliedschaft (stichtag : Datum) (uebtAus eingetragen verzichtet : Bool) : Option Mitgliedschaft :=
  if Datum.lt stichtag ⟨2008, 7, 4⟩ then none
  else if uebtAus && eingetragen then some .ordentlich
  else if verzichtet then some .ausserordentlichMoeglich else none

example : mitgliedschaft ⟨2026, 12, 26⟩ true true false = some .ordentlich := by decide +kernel
example : mitgliedschaft ⟨2026, 12, 26⟩ false false true = some .ausserordentlichMoeglich := by decide +kernel
example : mitgliedschaft ⟨2026, 12, 26⟩ false true false = none := by decide +kernel

/-! ## § 46: Hauptversammlung -/

/-- § 46 Abs 5: Ein Drittel der Wahlberechtigten außer der vorsitzenden Person ist anwesend; sonst dürfen die Erschienenen nach
einer Wartestunde über die vorliegende Tagesordnung beschließen. `none`: mehr Anwesende als Wahlberechtigte.
@key 10010804/p46/abs5 -/
def beschlussfaehig (stichtag : Datum) (anwesendOhneVorsitz wahlberechtigte : Nat) (wartestundeAbgelaufen
    vorliegendeTagesordnung : Bool) : Option Bool :=
  if wahlberechtigte < anwesendOhneVorsitz then none
  else abStichtag ⟨1994, 4, 29⟩ stichtag
    (decide (wahlberechtigte ≤ 3 * anwesendOhneVorsitz) ||
      (wartestundeAbgelaufen && vorliegendeTagesordnung && decide (0 < anwesendOhneVorsitz)))

theorem drittel_genau (s : Datum) (a w : Nat) (hs : Datum.lt s ⟨1994, 4, 29⟩ = false) (ha : a ≤ w) :
    beschlussfaehig s a w false false = some true ↔ w ≤ 3 * a := by
  have h : ¬ w < a := by omega
  simp [beschlussfaehig, abStichtag, hs, h]

example : beschlussfaehig ⟨2026, 12, 26⟩ 100 300 false false = some true := by decide +kernel
example : beschlussfaehig ⟨2026, 12, 26⟩ 99 300 false false = some false := by decide +kernel
example : beschlussfaehig ⟨2026, 12, 26⟩ 99 300 true true = some true := by decide +kernel
example : beschlussfaehig ⟨2026, 12, 26⟩ 99 300 true false = some false := by decide +kernel
example : beschlussfaehig ⟨2026, 12, 26⟩ 301 300 false false = none := by decide +kernel
example : beschlussfaehig ⟨2026, 12, 26⟩ 100 300 false false = some true :=
  (drittel_genau _ _ _ (by decide +kernel) (by decide)).2 (by decide)

/-- § 46 Abs 4: einfache Mehrheit der Anwesenden; die vorsitzende Person stimmt nur bei Stimmengleichheit mit. Bei Enthaltungen
ist offen, ob eine Mehrheit der abgegebenen Stimmen genügt oder die der Anwesenden nötig ist; das gilt auch für den
Gleichstand. Stimmt die vorsitzende Person dann dagegen, ist der Antrag nach beiden Lesarten abgelehnt. `none`: mehr Stimmen
als Anwesende oder niemand anwesend.
@key 10010804/p46/abs4 -/
def einfacheMehrheit (stichtag : Datum) (anwesendOhneVorsitz dafuer dagegen : Nat) (vorsitzDafuer : Option Bool) :
    Option Wertung :=
  if anwesendOhneVorsitz < dafuer + dagegen ∨ anwesendOhneVorsitz = 0 then none
  else abStichtag ⟨1994, 4, 29⟩ stichtag
    (if dafuer = dagegen then
       match vorsitzDafuer with
       | some true => if dafuer + dagegen = anwesendOhneVorsitz then .ja else .offen
       | some false => .nein
       | none => .offen
     else if dafuer < dagegen then .nein
     else if anwesendOhneVorsitz < 2 * dafuer then .ja else .offen)

example : einfacheMehrheit ⟨2026, 12, 26⟩ 10 6 4 none = some .ja := by decide +kernel
example : einfacheMehrheit ⟨2026, 12, 26⟩ 10 5 5 (some true) = some .ja := by decide +kernel
example : einfacheMehrheit ⟨2026, 12, 26⟩ 10 5 5 (some false) = some .nein := by decide +kernel
example : einfacheMehrheit ⟨2026, 12, 26⟩ 10 5 5 none = some .offen := by decide +kernel
example : einfacheMehrheit ⟨2026, 12, 26⟩ 10 4 6 (some true) = some .nein := by decide +kernel
example : einfacheMehrheit ⟨2026, 12, 26⟩ 10 5 2 none = some .offen := by decide +kernel
example : einfacheMehrheit ⟨2026, 12, 26⟩ 10 6 2 none = some .ja := by decide +kernel
example : einfacheMehrheit ⟨2026, 12, 26⟩ 10 2 2 (some true) = some .offen := by decide +kernel
example : einfacheMehrheit ⟨2026, 12, 26⟩ 10 2 2 (some false) = some .nein := by decide +kernel
example : einfacheMehrheit ⟨2026, 12, 26⟩ 0 0 0 (some true) = none := by decide +kernel
example : einfacheMehrheit ⟨2026, 12, 26⟩ 10 6 5 none = none := by decide +kernel

/-- § 46 Abs 6: Satzung, Geschäftsordnung, Beitragsordnung und Anträge zur Änderung der Wahlordnung brauchen zwei Drittel der
Anwesenden. Zählt die vorsitzende Person mit, braucht es mehr; an der Grenze `offen`.
@key 10010804/p46/abs6 -/
def zweiDrittel (stichtag : Datum) (anwesendOhneVorsitz dafuer : Nat) : Option Wertung :=
  if anwesendOhneVorsitz < dafuer ∨ anwesendOhneVorsitz = 0 then none
  else abStichtag ⟨1994, 4, 29⟩ stichtag
    (if 2 * (anwesendOhneVorsitz + 1) ≤ 3 * dafuer then .ja
     else if 2 * anwesendOhneVorsitz ≤ 3 * dafuer then .offen else .nein)

theorem zwei_drittel_ja (s : Datum) (a j : Nat) (hs : Datum.lt s ⟨1994, 4, 29⟩ = false) (hj : j ≤ a)
    (h : 2 * (a + 1) ≤ 3 * j) : zweiDrittel s a j = some .ja := by
  have h1 : ¬ (a < j ∨ a = 0) := by omega
  simp [zweiDrittel, abStichtag, hs, h1, h]

example : zweiDrittel ⟨2026, 12, 26⟩ 30 21 = some .ja := by decide +kernel
example : zweiDrittel ⟨2026, 12, 26⟩ 30 20 = some .offen := by decide +kernel
example : zweiDrittel ⟨2026, 12, 26⟩ 30 19 = some .nein := by decide +kernel
example : zweiDrittel ⟨2026, 12, 26⟩ 30 31 = none := by decide +kernel
example : zweiDrittel ⟨2026, 12, 26⟩ 0 0 = none := by decide +kernel
example : zweiDrittel ⟨2026, 12, 26⟩ 30 21 = some .ja :=
  zwei_drittel_ja _ _ _ (by decide +kernel) (by decide) (by decide)

/-- § 46 Abs 7 Satz 1: Verlangt ein Viertel der Mitglieder eine außerordentliche Hauptversammlung?
@key 10010804/p46/abs7/satz1 -/
def viertelVerlangt (mitglieder verlangende : Nat) : Bool := decide (0 < mitglieder ∧ mitglieder ≤ 4 * verlangende)

/-- § 46 Abs 7: Einberufung innerhalb von vierzehn Tagen ab dem Verlangen. `none`: kein Verlangen eines Viertels (dann gilt
die Pflicht nicht), mehr Verlangende als Mitglieder, Einberufung vor dem Verlangen oder früheres Recht. *Lesart*: einberufen heißt, die Einberufung ergeht.
@key 10010804/p46/abs7/satz1 -/
def einberufungRechtzeitig (mitglieder verlangende : Nat) (verlangen einberufung : Datum) : Option Wertung :=
  if mitglieder < verlangende || !viertelVerlangt mitglieder verlangende || Datum.lt einberufung verlangen then none
  else abStichtag ⟨1994, 4, 29⟩ verlangen
    (Fristende.rechtzeitigMitOderOhneVerschiebung (verlangen.plusTage 14) einberufung)

example : viertelVerlangt 400 100 = true := by decide
example : viertelVerlangt 401 100 = false := by decide
example : viertelVerlangt 0 0 = false := by decide
example : einberufungRechtzeitig 400 100 ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja := by decide +kernel
example : einberufungRechtzeitig 400 100 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein := by decide +kernel
example : einberufungRechtzeitig 400 401 ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = none := by decide +kernel
example : einberufungRechtzeitig 400 99 ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = none := by decide +kernel

/-! ## § 47 Abs 2: Vorstand -/

/-- § 47 Abs 2: einfache Stimmenmehrheit, bei Gleichstand entscheidet die vorsitzende Stimme. `none`, wenn Gesetz oder
Geschäftsordnung etwas anderes bestimmen.
@key 10010804/p47/abs2 -/
def vorstandsbeschluss (stichtag : Datum) (andersBestimmt : Bool) (dafuer dagegen : Nat) (vorsitzDafuer : Option Bool) :
    Option Wertung :=
  if andersBestimmt then none
  else abStichtag ⟨1994, 4, 29⟩ stichtag
    (if dagegen < dafuer then .ja else if dafuer < dagegen then .nein else
       match vorsitzDafuer with
       | some true => .ja
       | some false => .nein
       | none => .offen)

example : vorstandsbeschluss ⟨2026, 12, 26⟩ false 4 3 none = some .ja := by decide +kernel
example : vorstandsbeschluss ⟨2026, 12, 26⟩ false 3 4 (some true) = some .nein := by decide +kernel
example : vorstandsbeschluss ⟨2026, 12, 26⟩ false 3 3 (some true) = some .ja := by decide +kernel
example : vorstandsbeschluss ⟨2026, 12, 26⟩ false 3 3 (some false) = some .nein := by decide +kernel
example : vorstandsbeschluss ⟨2026, 12, 26⟩ true 4 3 none = none := by decide +kernel

/-! ## § 53: Aufsicht -/

inductive Organ where
  | hauptversammlung | gremialvorstand | praesidium | landesgeschaeftsstellen
  deriving DecidableEq

/-- § 53 Abs 4: Abberufung des Gremialvorstands oder des Präsidiums (§ 45 Z 2 und 3), wenn das Organ Befugnisse überschreitet,
Aufgaben vernachlässigt oder beschlussunfähig wird. Für die anderen Organe sagt Abs 4 nichts (`none`).
@key 10010804/p53/abs4/satz1 -/
def abzuberufen (stichtag : Datum) (organ : Organ) (ueberschreitet vernachlaessigt beschlussunfaehig : Wertung) :
    Option Wertung :=
  if organ = .hauptversammlung ∨ organ = .landesgeschaeftsstellen then none
  else abStichtag ⟨2003, 1, 1⟩ stichtag (Wertung.oder ueberschreitet (Wertung.oder vernachlaessigt beschlussunfaehig))

theorem hebg_ein_grund_genuegt (s : Datum) (v b : Wertung) (h : Datum.lt s ⟨2003, 1, 1⟩ = false) :
    abzuberufen s .praesidium .ja v b = some .ja := by
  unfold abzuberufen abStichtag
  rw [h]; simp [Wertung.oder]

example : abzuberufen ⟨2026, 12, 26⟩ .gremialvorstand .nein .nein .ja = some .ja := by decide +kernel
example : abzuberufen ⟨2026, 12, 26⟩ .gremialvorstand .nein .nein .nein = some .nein := by decide +kernel
example : abzuberufen ⟨2026, 12, 26⟩ .hauptversammlung .ja .ja .ja = none := by decide +kernel
example : abzuberufen ⟨2026, 12, 26⟩ .praesidium .ja .nein .nein = some .ja :=
  hebg_ein_grund_genuegt _ _ _ (by decide +kernel)

end AustrianLawLean.HebG.Gremium
