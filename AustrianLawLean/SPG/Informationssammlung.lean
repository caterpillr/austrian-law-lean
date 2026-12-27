import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wann stehe ich im Fahndungscomputer der Polizei, und wie lange? (§§ 57, 58 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 57 (`NOR40263022`) und § 58 (`NOR40263023`) in Kraft ab 23. Juli 2024.

* **Wer drinsteht:** Nicht nur Gesuchte. Auch wer angezeigt wurde, vermisst ist, Opfer wurde oder den Reisepass verloren hat, kann erfasst sein.
* **Nach einer Anzeige:** Spätestens fünf Jahre nach der letzten Speicherung ist der Eintrag für die Polizei gesperrt, früher, wenn kein Verdacht mehr besteht.
* **Sperren und löschen:** Zuerst wird der Zugriff gesperrt, zwei Jahre später werden die Daten wirklich gelöscht.
* **Wer nachsehen darf:** Behörden für Sicherheitsverwaltung, Strafverfolgung, Asyl- und Fremdenwesen, beim Eintrag zur Person auch für die Staatsbürgerschaft.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 57 und 58 SPG.

* **VfGH B1117/99** (Dokumentnummer `JFR_09989684_99B01117_01`): Wer eine Löschung vor Ablauf der Frist will, hat Anspruch auf eine Abwägung im Einzelfall. Die Behörde darf sie nicht »von vornherein« verweigern. Sonst verletzt sie das Recht auf Privatleben.
* **VfGH G94/00** (Dokumentnummer `JFR_09989684_00G00094_01`): Die Fristen für Daten nach einer Anzeige sind nicht verfassungswidrig. Die Behörde muss aber von sich aus ergänzen, wie es weiterging, »wie zB die Zurücklegung einer Anzeige durch die Staatsanwaltschaft« oder den Freispruch.
* **VwGH 2000/01/0018** (Dokumentnummer `JWR_2000010018_20010130X05`): Eine Abfrage erlaubt es nicht, jemanden auf die Wachstube mitzunehmen, »und zwar unabhängig davon, ob eine solche Anfrage hier zulässig war oder nicht«.

## Befunde

* **Eine Lücke bei Verfügungen des Pflegschaftsgerichts** (`spg_ekis_luecke`): § 57 Abs 1 Z 8a erlaubt den Eintrag, wenn ein Gericht zum Wohl eines Menschen verfügt hat (§ 259 Abs 4 ABGB). In der Liste der Sperrfristen des § 58 Abs 1 fehlt dieser Fall. Die Erläuterungen zur Regierungsvorlage (1103 BlgNR XXVII. GP) sagen dazu nichts. Es bleibt die allgemeine Pflicht des § 63 zu löschen, was nicht mehr benötigt wird. Dazu kommt die Prüfung nach § 58 Abs 2: Ändert sich sechs Jahre nichts, ist der Eintrag drei Monate später zu sperren, wenn niemand bestätigt, dass der Grund weiter besteht.
* **Ein Freispruch löscht nicht alles sofort** (`spg_ekis_sperre`): Gesperrt wird, wenn kein Verdacht mehr besteht. Auch dann bleiben die Daten zwei Jahre lang gesperrt gespeichert.
* **Früher löschen** (`spg_ekis_vorzeitig`): Wer das beantragt, hat Anspruch darauf, dass die Behörde seinen Fall abwägt.
* **Sperren nach einem Haftbefehl** (`spg_ekis_sperre`): Er bleibt nach dem Widerruf noch zwei Jahre sichtbar.
* **Fußballrowdys** (`spg_ekis_sperre`): Der Eintrag wird nach zwei Jahren gesperrt. Kam die Meldung aus dem Ausland, ist sie gleich nach dem Turnier zu löschen.

## Auslegung

* **Fristen:** Das Modell sperrt an dem Tag, an dem die Jahre voll sind. Steht im Gesetz keine Frist, sperrt es am Tag des Ereignisses.
* **Z 2 (befürchtete schwere Straftat):** Das Gesetz sagt „spätestens ein Jahr nach der Aufnahme“, außer der Grund besteht weiter. Das Modell nennt den spätesten Tag. Früher sperren darf die Behörde, und nach § 63 muss sie löschen, was sie nicht mehr braucht. Besteht der Grund nach einem Jahr weiter, nennt das Gesetz keinen neuen Zeitpunkt; das Modell nimmt den Tag, an dem er wegfällt.
* **Prüfpflicht:** § 58 Abs 2 nennt „7 bis 9“. Das Modell zählt Z 8a dazu, weil sie dazwischen steht.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 23. Juli 2024; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p57/abs1/satz1: Welche Angaben gespeichert werden (Name, Geburtsdatum, Anschrift, Lichtbild und andere).
* @nicht-modelliert p57/abs2/satz1: Einträge über Sachen, bei denen auch Menschen genannt sind, etwa gestohlene Autos.
* @nicht-modelliert p57/abs2/satz2: Abgleich mit der Zulassungsevidenz.
* @nicht-modelliert p57/abs2/satz3: Anmerkung des RIS zu einem aufgehobenen Absatz.
* @nicht-modelliert p58/abs2/satz3: Anmerkung des RIS zu einem aufgehobenen Absatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57, 58 SPG; VfGH B1117/99, G94/00; VwGH 2000/01/0018 | `spg_ekis_grund`, `spg_ekis_vorzeitig`, `spg_ekis_abfrage`, `spg_ekis_sperre`, `spg_ekis_luecke`, `spg_ekis_loeschen`, `spg_ekis_pruefung`

namespace AustrianLawLean.SPG.Informationssammlung

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Warum jemand eingetragen wird (§ 57 Abs 1 Z 1 bis 12). -/
inductive Grund where
  /-- Z 1: Haftbefehl oder Aufenthaltsermittlung durch Gericht, Staatsanwaltschaft oder Spruchsenat. -/
  | haftbefehl
  /-- Z 2: Er wird künftig wohl eine schwere Straftat nach EU-JZG oder SNG begehen. -/
  | kuenftigeStraftat (zuBefuerchten : Wertung)
  /-- Z 3: Vorführbefehl nach dem Strafvollzugsgesetz. -/
  | vorfuehrbefehl
  /-- Z 4: ausländischer Haftbefehl. -/
  | auslaendischerHaftbefehl (imInlandWirksam : Bool)
  /-- Z 5: Ermittlungen zur Abwehr oder Aufklärung gefährlicher Angriffe oder zur Abwehr krimineller Verbindungen. -/
  | abwehr
  /-- Z 6: Ermittlungen im Dienst der Strafrechtspflege, zum Beispiel nach einer Anzeige. -/
  | strafverfahren
  /-- Z 7: vermisst; Suizid, Gewalttat oder Unfall zu befürchten. -/
  | vermisst (tatsachen : Wertung)
  /-- Z 8: unbekannten Aufenthalts und wegen einer psychischen Beeinträchtigung hilflos. -/
  | hilflos (trifftZu : Wertung)
  /-- Z 8a: gerichtliche Verfügung zum Wohl des Betroffenen (§ 259 Abs 4 ABGB). -/
  | gerichtlicheVerfuegung
  /-- Z 9: minderjährig und unbekannten Aufenthalts. `ersuchen`: der Obsorgeberechtigten oder des Gerichts. -/
  | abgaengigesKind (ersuchen : Bool)
  /-- Z 10: Opfer einer Straftat. -/
  | opfer (dientKlaerungOderVerhinderung : Wertung)
  /-- Z 10a: Ein Gesuchter missbraucht seine Identität. -/
  | identitaetMissbraucht (einwilligung : Bool)
  /-- Z 11: hat einen gefährlichen Angriff begangen und könnte bei einer Amtshandlung angreifen. -/
  | gefaehrlichFuerPolizei (angriffBegangen zuBefuerchten : Wertung)
  /-- Z 11a: Gewalt bei einer Sportgroßveranstaltung. -/
  | sportgewalt (begangen zuBefuerchten : Wertung) (ausAuslandGemeldet : Bool)
  /-- Z 12: ausländischer Reisepass verloren oder gestohlen. -/
  | reisepassVerloren
  deriving DecidableEq, Repr

/-- § 57 Abs 1: Darf die Polizei den Menschen aus diesem Grund eintragen? `erforderlich`: für den Zweck der Datenverarbeitung.
    * @key p57/abs1/z1
    * @key p57/abs1/z2
    * @key p57/abs1/z3
    * @key p57/abs1/z4
    * @key p57/abs1/z5
    * @key p57/abs1/z6
    * @key p57/abs1/z7
    * @key p57/abs1/z8
    * @key p57/abs1/z8a
    * @key p57/abs1/z9
    * @key p57/abs1/z10
    * @key p57/abs1/z10a
    * @key p57/abs1/z11
    * @key p57/abs1/z11a
    * @key p57/abs1/z12 -/
def darfEintragen (erforderlich : Wertung) : Grund → Wertung
  | .haftbefehl | .vorfuehrbefehl | .abwehr | .strafverfahren | .gerichtlicheVerfuegung | .reisepassVerloren => erforderlich
  | .auslaendischerHaftbefehl b | .abgaengigesKind b | .identitaetMissbraucht b => und (ofBool b) erforderlich
  | .kuenftigeStraftat w | .vermisst w | .hilflos w | .opfer w => und w erforderlich
  | .gefaehrlichFuerPolizei a b | .sportgewalt a b _ => und (und a b) erforderlich

/-- Wofür eine Behörde nachsehen will. -/
inductive Abfragezweck where
  | sicherheitsverwaltung
  | asylUndFremde
  | strafrechtspflege
  | staatsbuergerschaft
  /-- Ein anderer Zweck. `ausdruecklichErlaubt`: durch ein anderes Gesetz. -/
  | anderer (ausdruecklichErlaubt : Bool)
  deriving DecidableEq, Repr

/-- § 57 Abs 3: Darf die Behörde abfragen? `eintragZurPerson`: Eintrag nach Abs 1, nicht nur eine Sache nach Abs 2.
    * @key p57/abs3/satz1
    * @key p57/abs3/satz2
    * @key p57/abs3/satz3
    * @key p57/abs3/satz4 -/
def darfAbfragen (eintragZurPerson : Bool) : Abfragezweck → Bool
  | .sicherheitsverwaltung | .asylUndFremde | .strafrechtspflege => true
  | .staatsbuergerschaft => eintragZurPerson
  | .anderer b => b

/-- Was seit dem Eintrag geschehen ist, jeweils mit Tag. -/
structure Verlauf where
  /-- Letzte Aufnahme aus diesem Grund. -/
  aufnahme : Datum
  /-- Widerruf des Haft- oder Vorführbefehls. -/
  widerruf : Option Datum
  /-- Der Gesuchte wurde gefunden. -/
  gefunden : Option Datum
  /-- Verdacht, Gefahr oder Zweck sind weggefallen. -/
  weggefallen : Option Datum
  /-- Ende der Sportgroßveranstaltung. -/
  veranstaltungsende : Option Datum
  deriving DecidableEq, Repr

/-- § 58 Abs 1: Ab welchem Tag ist der Eintrag nach dem bisherigen Verlauf gesperrt? `none`: noch nicht, oder das Gesetz nennt für diesen Grund nichts. Beim ausländischen Sportfall ist an diesem Tag zu löschen. Bei einer befürchteten schweren Straftat (Z 2) ist es der späteste Tag; früher zu sperren ist erlaubt.
    * @key p58/abs1/satz1
    * @key p58/abs1/z1
    * @key p58/abs1/z2
    * @key p58/abs1/z3
    * @key p58/abs1/z4
    * @key p58/abs1/z5
    * @key p58/abs1/z6
    * @key p58/abs1/z7
    * @key p58/abs1/z8
    * @key p58/abs1/z9
    * @key p58/abs1/z10
    * @key p58/abs1/z11 -/
def Grund.sperreAb (g : Grund) (v : Verlauf) : Option Datum :=
  match g with
  | .haftbefehl | .auslaendischerHaftbefehl _ => v.widerruf.map (plusJahre · 2)
  | .vorfuehrbefehl => v.widerruf
  | .kuenftigeStraftat _ => v.weggefallen.map fun d => if le d (plusJahre v.aufnahme 1) then plusJahre v.aufnahme 1 else d
  | .abwehr | .opfer _ | .identitaetMissbraucht _ | .gefaehrlichFuerPolizei .. | .reisepassVerloren => v.weggefallen
  | .strafverfahren => match v.weggefallen with
    | some d => some (if le d (plusJahre v.aufnahme 5) then d else plusJahre v.aufnahme 5)
    | none => some (plusJahre v.aufnahme 5)
  | .vermisst _ | .hilflos _ | .abgaengigesKind _ => v.gefunden.map (plusJahre · 5)
  | .sportgewalt _ _ true => v.veranstaltungsende
  | .sportgewalt _ _ false => some (plusJahre v.aufnahme 2)
  | .gerichtlicheVerfuegung => none

/-- § 58 Abs 1 vorletzter Satz: Ab wann sind gesperrte Daten auch physisch zu löschen? Der ausländische Sportfall wird sofort gelöscht.
    * @key p58/abs1/s1/satz1 -/
def Grund.loeschenAb (g : Grund) (v : Verlauf) : Option Datum :=
  match g with
  | .sportgewalt _ _ true => g.sperreAb v
  | _ => (g.sperreAb v).map (plusJahre · 2)

/-- § 58 Abs 1 letzter Satz: Darf die Sperre aufgehoben werden?
    * @key p58/abs1/s1/satz2 -/
def darfEntsperren (zurKontrolleNeuerSpeicherung : Bool) (schonPhysischGeloescht : Bool) : Bool := zurKontrolleNeuerSpeicherung && !schonPhysischGeloescht

/-- § 58 Abs 2 Satz 1: Nach so vielen Jahren ohne Änderung muss die Behörde den Eintrag prüfen. `none`: Abs 2 nennt diesen Grund nicht.
    * @key p58/abs2/satz1 -/
def Grund.pruefenNachJahren : Grund → Option Nat
  | .opfer _ | .gefaehrlichFuerPolizei .. => some 3
  | .haftbefehl | .vorfuehrbefehl | .auslaendischerHaftbefehl _ | .abwehr | .vermisst _ | .hilflos _ | .gerichtlicheVerfuegung | .abgaengigesKind _ | .reisepassVerloren => some 6
  | .kuenftigeStraftat _ | .strafverfahren | .identitaetMissbraucht _ | .sportgewalt .. => none

/-- § 58 Abs 2 Satz 2: Ab wann ist zu sperren, wenn niemand bestätigt, dass der Grund weiter besteht?
    * @key p58/abs2/satz2 -/
def Grund.sperreOhneBestaetigung (g : Grund) (letzteAenderung : Datum) (bestaetigt : Bool) : Option Datum :=
  if bestaetigt then none else g.pruefenNachJahren.map fun n => plusMonate (plusJahre letzteAenderung n) 3

/-- Ein Eintrag vom 1. März 2024, seither ist nichts geschehen. -/
def beispielVerlauf : Verlauf := ⟨⟨2024, 3, 1⟩, none, none, none, none⟩

/-- VfGH B1117/99: Darf die Behörde eine Löschung vor Ablauf der Frist ablehnen? `imEinzelfallAbgewogen`: Sie hat die Umstände dieses Falls geprüft. `loeschungUeberwiegt`: Das Interesse an der Löschung wiegt schwerer. -/
def ablehnungZulaessig (imEinzelfallAbgewogen : Bool) (loeschungUeberwiegt : Wertung) : Wertung := und (ofBool imEinzelfallAbgewogen) (nicht loeschungUeberwiegt)

/-- Wer eingetragen werden darf, auch ohne selbst verdächtig zu sein. -/
theorem spg_ekis_grund :
    darfEintragen ja .haftbefehl = ja ∧ darfEintragen nein .haftbefehl = nein ∧ darfEintragen ja .vorfuehrbefehl = ja ∧ darfEintragen ja .abwehr = ja ∧ darfEintragen ja .strafverfahren = ja ∧ darfEintragen ja .gerichtlicheVerfuegung = ja ∧
    darfEintragen ja .reisepassVerloren = ja ∧ darfEintragen ja (.auslaendischerHaftbefehl true) = ja ∧ darfEintragen ja (.auslaendischerHaftbefehl false) = nein ∧ darfEintragen ja (.abgaengigesKind true) = ja ∧ darfEintragen ja (.abgaengigesKind false) = nein ∧
    darfEintragen ja (.identitaetMissbraucht true) = ja ∧ darfEintragen ja (.identitaetMissbraucht false) = nein ∧ darfEintragen ja (.kuenftigeStraftat ja) = ja ∧ darfEintragen ja (.kuenftigeStraftat nein) = nein ∧ darfEintragen ja (.vermisst ja) = ja ∧
    darfEintragen ja (.vermisst nein) = nein ∧ darfEintragen ja (.hilflos ja) = ja ∧ darfEintragen ja (.hilflos nein) = nein ∧ darfEintragen ja (.opfer ja) = ja ∧ darfEintragen ja (.opfer nein) = nein ∧
    darfEintragen ja (.gefaehrlichFuerPolizei ja ja) = ja ∧ darfEintragen ja (.gefaehrlichFuerPolizei ja nein) = nein ∧ darfEintragen ja (.gefaehrlichFuerPolizei nein ja) = nein ∧
    darfEintragen ja (.sportgewalt ja ja false) = ja ∧ darfEintragen ja (.sportgewalt ja nein false) = nein := by
  decide

/-- Befund: Vor Ablauf der Frist muss die Behörde im Einzelfall abwägen. -/
theorem spg_ekis_vorzeitig : ablehnungZulaessig false nein = nein ∧ ablehnungZulaessig true nein = ja ∧ ablehnungZulaessig true ja = nein ∧ ablehnungZulaessig true offen = offen := by
  decide

/-- Wer abfragen darf. -/
theorem spg_ekis_abfrage :
    darfAbfragen false .sicherheitsverwaltung = true ∧ darfAbfragen false .asylUndFremde = true ∧ darfAbfragen false .strafrechtspflege = true ∧ darfAbfragen true .staatsbuergerschaft = true ∧
    darfAbfragen false .staatsbuergerschaft = false ∧ darfAbfragen true (.anderer false) = false ∧ darfAbfragen true (.anderer true) = true := by
  decide

/-- Befund: Wann der Eintrag gesperrt wird. Nach einer Anzeige spätestens nach fünf Jahren, bei weggefallenem Verdacht sofort. -/
theorem spg_ekis_sperre :
    let v := beispielVerlauf
    Grund.strafverfahren.sperreAb v = some ⟨2029, 3, 1⟩ ∧ Grund.strafverfahren.sperreAb { v with weggefallen := some ⟨2024, 9, 10⟩ } = some ⟨2024, 9, 10⟩ ∧ Grund.strafverfahren.sperreAb { v with weggefallen := some ⟨2030, 1, 1⟩ } = some ⟨2029, 3, 1⟩ ∧
    Grund.haftbefehl.sperreAb v = none ∧ Grund.haftbefehl.sperreAb { v with widerruf := some ⟨2025, 6, 1⟩ } = some ⟨2027, 6, 1⟩ ∧ (Grund.auslaendischerHaftbefehl true).sperreAb { v with widerruf := some ⟨2025, 6, 1⟩ } = some ⟨2027, 6, 1⟩ ∧
    Grund.vorfuehrbefehl.sperreAb { v with widerruf := some ⟨2025, 6, 1⟩ } = some ⟨2025, 6, 1⟩ ∧ (Grund.kuenftigeStraftat ja).sperreAb v = none ∧ (Grund.kuenftigeStraftat ja).sperreAb { v with weggefallen := some ⟨2024, 9, 10⟩ } = some ⟨2025, 3, 1⟩ ∧
    Grund.strafverfahren.sperreAb { v with weggefallen := some ⟨2028, 9, 10⟩ } = some ⟨2028, 9, 10⟩ ∧ (Grund.kuenftigeStraftat ja).sperreAb { v with weggefallen := some ⟨2025, 9, 10⟩ } = some ⟨2025, 9, 10⟩ ∧
    (Grund.kuenftigeStraftat ja).sperreAb { v with weggefallen := some ⟨2026, 9, 10⟩ } = some ⟨2026, 9, 10⟩ ∧ Grund.abwehr.sperreAb { v with weggefallen := some ⟨2024, 9, 10⟩ } = some ⟨2024, 9, 10⟩ ∧ (Grund.opfer ja).sperreAb v = none ∧
    (Grund.vermisst ja).sperreAb { v with gefunden := some ⟨2024, 3, 5⟩ } = some ⟨2029, 3, 5⟩ ∧ (Grund.hilflos ja).sperreAb { v with gefunden := some ⟨2024, 3, 5⟩ } = some ⟨2029, 3, 5⟩ ∧ (Grund.abgaengigesKind true).sperreAb { v with gefunden := some ⟨2024, 3, 5⟩ } = some ⟨2029, 3, 5⟩ ∧
    (Grund.sportgewalt ja ja false).sperreAb v = some ⟨2026, 3, 1⟩ ∧ (Grund.sportgewalt ja ja true).sperreAb { v with veranstaltungsende := some ⟨2024, 3, 20⟩ } = some ⟨2024, 3, 20⟩ := by
  decide +kernel

/-- Befund: Für die gerichtliche Verfügung zum Wohl des Betroffenen nennt § 58 Abs 1 keine Sperre, was immer geschehen ist. -/
theorem spg_ekis_luecke (v : Verlauf) : Grund.gerichtlicheVerfuegung.sperreAb v = none ∧ Grund.gerichtlicheVerfuegung.loeschenAb v = none := ⟨rfl, rfl⟩

/-- Zwei Jahre nach der Sperre wird wirklich gelöscht. -/
theorem spg_ekis_loeschen :
    let v := beispielVerlauf
    Grund.strafverfahren.loeschenAb v = some ⟨2031, 3, 1⟩ ∧ Grund.strafverfahren.loeschenAb { v with weggefallen := some ⟨2024, 9, 10⟩ } = some ⟨2026, 9, 10⟩ ∧ (Grund.sportgewalt ja ja false).loeschenAb v = some ⟨2028, 3, 1⟩ ∧
    (Grund.sportgewalt ja ja true).loeschenAb { v with veranstaltungsende := some ⟨2024, 3, 20⟩ } = some ⟨2024, 3, 20⟩ ∧ darfEntsperren true false = true ∧ darfEntsperren false false = false ∧ darfEntsperren true true = false := by
  decide +kernel

/-- Alte Einträge sind nach drei oder sechs Jahren zu prüfen und nach weiteren drei Monaten zu sperren, wenn niemand den Grund bestätigt. -/
theorem spg_ekis_pruefung :
    (Grund.opfer ja).sperreOhneBestaetigung ⟨2020, 3, 1⟩ false = some ⟨2023, 6, 1⟩ ∧ (Grund.gefaehrlichFuerPolizei ja ja).sperreOhneBestaetigung ⟨2020, 3, 1⟩ false = some ⟨2023, 6, 1⟩ ∧
    Grund.haftbefehl.sperreOhneBestaetigung ⟨2020, 3, 1⟩ false = some ⟨2026, 6, 1⟩ ∧ Grund.haftbefehl.sperreOhneBestaetigung ⟨2020, 3, 1⟩ true = none ∧ Grund.gerichtlicheVerfuegung.sperreOhneBestaetigung ⟨2020, 3, 1⟩ false = some ⟨2026, 6, 1⟩ ∧
    Grund.strafverfahren.sperreOhneBestaetigung ⟨2020, 3, 1⟩ false = none := by
  decide +kernel

end AustrianLawLean.SPG.Informationssammlung
