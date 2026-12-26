import AustrianLawLean.GemeindeOrdnung.Haushalt
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländische Gemeindeordnung 2003: Kassenkredite, Darlehen, Voranschlag, Rechnungsabschluss und Genehmigungen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländische Gemeindeordnung 2003, Gesetzesnummer 20000221, Fassung vom 26. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LBG…`):

* **§ 68 Abs 4** (`LBG40021521`): „Sofern der Voranschlag nicht rechtzeitig beschlossen werden kann, hat der Bürgermeister bis
  spätestens 31. Jänner des Haushaltsjahres den Entwurf des Voranschlags der Aufsichtsbehörde vorzulegen.“
* **§ 69** (`LBG40004173`): Ohne Voranschlag ist der Bürgermeister im ersten Viertel ermächtigt; „Ist auch nach Ablauf des ersten
  Viertels des Haushaltsjahres vom Gemeinderat der Voranschlag noch nicht beschlossen, so ist für ein weiteres Vierteljahr Abs. 2
  sinngemäß anzuwenden.“
* **§ 70 Abs 3** (`LBG40021522`): Ein Nachtragsvoranschlag ist vorzulegen, wenn eine Überschreitung nicht bedeckt werden kann
  (Z 1), der Ausgleich nur durch eine Änderung eingehalten werden kann (Z 2) oder „Kreditübertragungen oder Mehreinzahlungen
  jeweils 10% der Einzahlungen der operativen Gebarung des Finanzierungsvoranschlags übersteigen“ (Z 3).
* **§ 72 Abs 1a** (`LBG40028817`): In der Haushaltskonsolidierung: „Die Aufnahme von mehr als einem Darlehen innerhalb eines
  Zeitraumes von fünf Jahren ab erstmaliger Darlehensaufnahme ist unzulässig.“
* **§ 74** (`LBG40024558`): Kassenkredite sind „innerhalb des Haushaltsjahres zurückzuzahlen“; „Die Gesamtsumme der Kassenkredite
  darf ein Sechstel der veranschlagten Einzahlungen des Finanzierungshaushalts des laufenden Haushaltsjahres nicht
  überschreiten.“ Einzahlungen für Projekte im Nachweis der Investitionstätigkeit zählen nicht.
* **§ 75 Abs 3 und 5** (`LBG40022537`): Vorlage an den Gemeinderat „spätestens drei Monate nach Ablauf des Haushaltsjahres“,
  Vorlage an die Aufsichtsbehörde „spätestens vier Monate nach Ablauf des Haushaltsjahres“ möglich.
* **§ 87 Abs 2** (`LBG40021531`): Genehmigung der Landesregierung unter anderem für den Verkauf unbeweglicher Sachen, „wenn ihr
  Wert fünf Prozent der Einzahlungen der operativen Gebarung des Finanzierungsvoranschlags des laufenden Haushaltsjahres
  übersteigt“, für Darlehen (außer Kassenkrediten und Förderdarlehen), Haftungen und Immobilienleasing.

**§ 61 Abs 4** (`LBG40018438`): „Finanzgeschäfte mit Fremdwährungsrisiko dürfen nicht getätigt oder abgeschlossen werden.“
`genehmigungNachAbs2` und `fuenfjahresgrenzeEingehalten` prüfen dieses Verbot nicht.

## Geltungsbeginn

§ 68 und § 70 ab dem 1. Jänner 2020, § 72 ab dem 12. Dezember 2025, § 74 ab dem 1. Jänner 2023,
§ 75 ab dem 1. Juli 2021, § 87 ab dem 1. Jänner 2020. Für einen früheren Stichtag antwortet das Modell mit `none`. Bis
31. Dezember 2022 galt für § 74 ein Abs 4 (im Haushaltsjahr 2022 ein Viertel statt ein Sechstel, `LBG40024549`), und § 72
kannte vor dem 12. Dezember 2025 keinen Abs 1a (`LBG40024557`).

## Rechtsprechung

Abgefragt am 26. Dezember 2026 in den Rechtssätzen (Justiz, VwGH, VfGH, LVwG): ‚GdO Bgld 2003‘ §§ 68, 72 und 74 ohne
Treffer; § 75 VwGH 1 (13. August 2020, Ra 2020/01/0213: Zuständigkeit bei der Prüfung der Beschlüsse), § 87 VwGH 1
(20. September 2012, 2010/06/0206: die Verbreiterung einer Gemeindestraße braucht keine Zustimmung). Beide ändern an den
Antworten nichts.

## COVID-19

LGBl. Nr. 34/2020 (bis 30. Juni 2021) und 5/2021 (1. Juli bis 31. Dezember 2021) haben § 72 Abs 5, § 74 Abs 4 und § 75 Abs 7
befristet geändert. Die Zeiten, für die das Modell diese Fragen beantwortet (§ 74 ab 2023, § 72 Abs 1a ab 12. Dezember 2025,
§ 75 ab 1. Juli 2021 für Abschlüsse ab 2021), sind davon nicht berührt.

## Lesarten

* **Jahrestag bei § 72 Abs 1a:** Ob das zweite Darlehen genau am fünften Jahrestag noch „innerhalb“ des Zeitraums liegt, sagt
  der Satz nicht; das Modell gibt `offen`.
* **§ 72 Abs 1a nach fünf Jahren:** Ob mit dem nächsten Darlehen eine neue Frist von fünf Jahren beginnt, sagt der Satz nicht;
  `fuenfjahresgrenzeEingehalten` setzt voraus, dass seit `erstes` noch keines aufgenommen wurde.
* **Kassenkredite ohne Beschluss:** Die Höhe beschließt der Gemeinderat (§ 68 Abs 2 Z 2); ohne Voranschlag nutzt der
  Bürgermeister nach § 69 Abs 2 Z 3 die Höhe des Vorjahres. `gedecktDurchBeschluss` sagt, ob der Betrag davon gedeckt ist.
* **§ 70 Abs 3 Z 3 „jeweils“:** Kreditübertragungen und Mehreinzahlungen werden je für sich mit den 10 % verglichen.
* **Fristen an freien Tagen** wie in `GemeindeOrdnung/Sitzungsfristen.lean`.

## Befunde

* **Ein Sechstel, und für Projekte gar nicht (`BgldGO.Haushalt.nie_fuer_projekt`).**
* **In der Konsolidierung nur ein Darlehen je fünf Jahre (`weiteres_darlehen_in_fuenf_jahren`).**
* **Verkauf bis fünf Prozent ohne Genehmigung (`verkauf_bis_fuenf_prozent_frei`).**

## Nicht modelliert

* §§ 67 (Gliederung), 68 Abs 1 bis 3 und 5, 69 (Haushaltsführung ohne Voranschlag: Ermächtigung des Bürgermeisters), 70 Abs 1, 2, 4 und 5, 71 (Anordnung), 72 Abs 1 (Zweck und Gefährdung als
  Voraussetzungen), Abs 2 bis 4, 73 (Gewähren von Darlehen und Haftungen).
* § 87 Abs 2 Z 8 und 9 (Unternehmungen, Veranlagungen), Abs 3 (Versagung), Abs 4 (Rechtswirksamkeit).

-/

-- Modultabelle: §§ 68, 70, 72, 74, 75 und 87 Bgld. GemO (Burgenland) | `nie_fuer_projekt`, `weiteres_darlehen_in_fuenf_jahren`, `verkauf_bis_fuenf_prozent_frei`

namespace AustrianLawLean.BgldGO.Haushalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Haushalt
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 74: Kassenkredite -/

/-- § 74 und § 61 Abs 4 (kein Fremdwährungsrisiko): `betrag` ist die Gesamtsumme aller Kassenkredite (§ 74 Abs 3), `einzahlungen`
sind die veranschlagten Einzahlungen ohne die Projekte des Investitionsnachweises, `gedecktDurchBeschluss`: Der Betrag liegt in
der vom Gemeinderat beschlossenen Höhe (§ 68 Abs 2 Z 2) oder wird ohne Voranschlag nach § 69 Abs 2 Z 3 genutzt. Zweck und
Rückzahlung prüft die Funktion sonst nicht. -/
def kassenkreditGrenzeEingehalten (betrag einzahlungen : Nat) (gedecktDurchBeschluss fuerProjekt fremdwaehrungsrisiko : Bool)
    (stichtag : Datum) : Option Bool :=
  seit ⟨2023, 1, 1⟩ stichtag
    (gedecktDurchBeschluss && !fuerProjekt && !fremdwaehrungsrisiko && imAnteil betrag einzahlungen 1 6)

/-- § 74 Abs 2: Rückzahlung innerhalb des Haushaltsjahres `jahr`. -/
def rueckzahlungRechtzeitig (jahr : Nat) (tag stichtag : Datum) : Option Bool :=
  seit ⟨2023, 1, 1⟩ stichtag (Datum.le ⟨jahr, 1, 1⟩ tag && Datum.le tag ⟨jahr, 12, 31⟩)

/-- Für Projekte im Nachweis der Investitionstätigkeit ist ein Kassenkredit nie zulässig. -/
theorem nie_fuer_projekt (b e : Nat) (g w : Bool) (s : Datum) : kassenkreditGrenzeEingehalten b e g true w s ≠ some true := by
  unfold kassenkreditGrenzeEingehalten seit
  split <;> simp

/-- Beispiel: bei 600 000 Euro Einzahlungen sind 100 000 Euro möglich, wenn der Gemeinderat sie beschlossen hat. -/
example : kassenkreditGrenzeEingehalten 10000000 60000000 true false false ⟨2026, 1, 1⟩ = some true ∧
    kassenkreditGrenzeEingehalten 10000001 60000000 true false false ⟨2026, 1, 1⟩ = some false ∧
    kassenkreditGrenzeEingehalten 100 60000000 false false false ⟨2026, 1, 1⟩ = some false ∧
    kassenkreditGrenzeEingehalten 100 60000000 true false false ⟨2022, 12, 31⟩ = none ∧
    kassenkreditGrenzeEingehalten 100 60000000 true false true ⟨2026, 1, 1⟩ = some false ∧
    rueckzahlungRechtzeitig 2026 ⟨2026, 12, 31⟩ ⟨2026, 1, 1⟩ = some true ∧
    rueckzahlungRechtzeitig 2026 ⟨2027, 1, 1⟩ ⟨2026, 1, 1⟩ = some false := by decide +kernel

/-! ## § 72 Abs 1a: Darlehen in der Haushaltskonsolidierung -/

/-- § 72 Abs 1a: Ist ein weiteres Darlehen am Tag `neu` zulässig, wenn das erste am Tag `erstes` aufgenommen wurde?
`erstes` ist das letzte Darlehen,
das die Fünfjahresfrist ausgelöst hat, und seither wurde noch kein weiteres aufgenommen. `ja` heißt nur: Die Fünfjahresgrenze steht
nicht entgegen. `none`: `neu` vor `erstes`. -/
def fuenfjahresgrenzeEingehalten (erstes neu stichtag : Datum) : Option Wertung :=
  if Datum.lt neu erstes then none
  else seit ⟨2025, 12, 12⟩ stichtag
    (if erstes.jahr < 2000 then .offen
     else if Datum.lt neu (erstes.plusJahre 5) then .nein
     else if neu = erstes.plusJahre 5 then .offen
     else .ja)

/-- Vor dem fünften Jahrestag ist ein weiteres Darlehen unzulässig. -/
theorem weiteres_darlehen_in_fuenf_jahren (a b s : Datum) (hs : Datum.le ⟨2025, 12, 12⟩ s = true) (ha : 2000 ≤ a.jahr)
    (hab : Datum.lt b a = false) (h : Datum.lt b (a.plusJahre 5) = true) : fuenfjahresgrenzeEingehalten a b s = some .nein := by
  unfold fuenfjahresgrenzeEingehalten seit
  have h1 : ¬(a.jahr < 2000) := by omega
  simp [hab, ite_eq_left hs, h1, h]

/-- Beispiel: erstes Darlehen am 1. März 2026. -/
example : fuenfjahresgrenzeEingehalten ⟨2026, 3, 1⟩ ⟨2031, 2, 28⟩ ⟨2026, 3, 1⟩ = some .nein ∧
    fuenfjahresgrenzeEingehalten ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    fuenfjahresgrenzeEingehalten ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ ⟨2026, 3, 1⟩ = some .ja ∧
    fuenfjahresgrenzeEingehalten ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ ⟨2025, 12, 11⟩ = none ∧
    fuenfjahresgrenzeEingehalten ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩ = none := by decide +kernel

/-! ## § 68 Abs 4: ohne Voranschlag -/

/-- § 68 Abs 4: Entwurf an die Aufsichtsbehörde bis spätestens 31. Jänner, wenn der Voranschlag nicht rechtzeitig kommt. `none`:
Haushaltsjahr vor 2020. -/
def entwurfAnAufsicht (jahr : Nat) (tag stichtag : Datum) : Option Wertung :=
  if jahr < 2020 then none
  else seit ⟨2020, 1, 1⟩ stichtag (if Datum.lt tag ⟨jahr, 1, 1⟩ then .ja else binnenTagen ⟨jahr, 1, 1⟩ tag 30)

/-- Beispiel: der 31. Jänner 2027 ist ein Sonntag, der 1. Februar daher offen. -/
example : entwurfAnAufsicht 2027 ⟨2026, 12, 20⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    entwurfAnAufsicht 2027 ⟨2027, 1, 31⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    entwurfAnAufsicht 2027 ⟨2027, 2, 1⟩ ⟨2027, 1, 1⟩ = some .offen ∧
    entwurfAnAufsicht 2027 ⟨2027, 2, 2⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    entwurfAnAufsicht 2019 ⟨2019, 1, 2⟩ ⟨2020, 1, 1⟩ = none := by
  decide +kernel

/-! ## § 70 Abs 3: Nachtragsvoranschlag -/

/-- § 70 Abs 3 Z 1 bis 3 (`nein`: Abs 3 verlangt keinen Nachtrag): `unbedeckbar` ist Z 1, `ausgleichNurMitAenderung` Z 2; Beträge in Cent. -/
def nachtragPflichtAbs3 (unbedeckbar ausgleichNurMitAenderung : Wertung) (uebertragungen mehreinzahlungen einzahlungen : Nat)
    (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (Wertung.oder (Wertung.oder unbedeckbar ausgleichNurMitAenderung)
      (Wertung.ofBool (!imAnteil uebertragungen einzahlungen 10 100 || !imAnteil mehreinzahlungen einzahlungen 10 100)))

/-- Beispiel: je 10 % (hier 100 000 Euro) sind noch nicht „übersteigen“; die Summe beider wird nicht gebildet. -/
example : nachtragPflichtAbs3 .nein .nein 10000000 10000000 100000000 ⟨2026, 1, 1⟩ = some .nein ∧
    nachtragPflichtAbs3 .nein .nein 10000001 0 100000000 ⟨2026, 1, 1⟩ = some .ja ∧
    nachtragPflichtAbs3 .nein .nein 0 10000001 100000000 ⟨2026, 1, 1⟩ = some .ja ∧
    nachtragPflichtAbs3 .offen .nein 0 0 100000000 ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

/-! ## § 75: Rechnungsabschluss -/

/-- § 75 Abs 3: Vorlage an den Gemeinderat spätestens drei Monate nach Ablauf des Haushaltsjahres. -/
def abschlussAnGemeinderat (jahr : Nat) (tag stichtag : Datum) : Option Wertung :=
  if jahr < 2021 || Datum.lt tag ⟨jahr, 12, 31⟩ then none
  else seit ⟨2021, 7, 1⟩ stichtag (binnenMonaten ⟨jahr, 12, 31⟩ tag 3)

/-- § 75 Abs 5: der Aufsichtsbehörde spätestens vier Monate nach Ablauf des Haushaltsjahres. -/
def abschlussAnAufsicht (jahr : Nat) (tag stichtag : Datum) : Option Wertung :=
  if jahr < 2021 || Datum.lt tag ⟨jahr, 12, 31⟩ then none
  else seit ⟨2021, 7, 1⟩ stichtag (binnenMonaten ⟨jahr, 12, 31⟩ tag 4)

/-- Beispiel. -/
example : abschlussAnGemeinderat 2026 ⟨2027, 3, 31⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    abschlussAnGemeinderat 2026 ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    abschlussAnAufsicht 2026 ⟨2027, 4, 30⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    abschlussAnAufsicht 2026 ⟨2027, 5, 3⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    abschlussAnGemeinderat 2020 ⟨2021, 3, 1⟩ ⟨2021, 7, 1⟩ = none ∧
    abschlussAnGemeinderat 2026 ⟨2026, 12, 30⟩ ⟨2027, 1, 1⟩ = none ∧
    abschlussAnAufsicht 2020 ⟨2021, 3, 1⟩ ⟨2021, 7, 1⟩ = none ∧
    abschlussAnAufsicht 2026 ⟨2026, 12, 30⟩ ⟨2027, 1, 1⟩ = none ∧
    abschlussAnAufsicht 2021 ⟨2021, 12, 31⟩ ⟨2022, 1, 1⟩ = some .ja := by decide +kernel

/-! ## § 87 Abs 2: Genehmigung der Landesregierung -/

/-- § 87 Abs 2 Z 1 bis 7. Bei der Verpfändung zählt `landesDarlehen`: Darlehen des Landes oder eines von diesem eingerichteten
Fonds (nicht des Bundes). Bei Darlehen und Haftungen heißt `foerderung`: vom Bund, Land oder einem von ihnen eingerichteten
Fonds zu Förderungszwecken gewährt (bei Darlehen auch für ein Kindergarten- oder Schulbauprogramm mit Förderung). Bei Z 6 gilt
die Förderausnahme nur für Haftungen für Darlehen; für Schuldbeitritt, Schuldübernahme und Wechselverbindlichkeiten ist
`foerderdarlehen := false` anzugeben. -/
inductive Geschaeft where
  | erwerbEntgeltlich (mitFremdmitteln : Bool)
  | veraeusserungUnentgeltlich (trennstueck : Bool)
  | verpfaendung (leitungsservitut : Bool) (landesDarlehen : Bool)
  | veraeusserungEntgeltlich (wert : Nat)
  | darlehen (kassenkredit foerderung : Bool)
  | haftung (foerderdarlehen : Bool)
  | immobilienLeasing

/-- § 87 Abs 2 (Rechenhilfe ohne Stichtag; die Antwort gibt `genehmigungNachAbs2`): braucht das Geschäft nach Abs 2 die Genehmigung (andere Gesetze können mehr verlangen, Abs 1)? `einzahlungen` sind die Einzahlungen der operativen Gebarung in Cent. -/
def noetig (g : Geschaeft) (einzahlungen : Nat) : Bool :=
  match g with
  | .erwerbEntgeltlich f => f
  | .veraeusserungUnentgeltlich t => !t
  | .verpfaendung l f => !l && !f
  | .veraeusserungEntgeltlich w => !imAnteil w einzahlungen 5 100
  | .darlehen k f => !k && !f
  | .haftung f => !f
  | .immobilienLeasing => true

def genehmigungNachAbs2 (g : Geschaeft) (einzahlungen : Nat) (stichtag : Datum) : Option Bool :=
  seit ⟨2020, 1, 1⟩ stichtag (noetig g einzahlungen)

/-- Ein Verkauf, dessen Wert fünf Prozent der Einzahlungen nicht übersteigt, braucht keine Genehmigung. -/
theorem verkauf_bis_fuenf_prozent_frei (w e : Nat) (h : w * 100 ≤ e * 5) :
    noetig (.veraeusserungEntgeltlich w) e = false := by
  simp [noetig, imAnteil, h]

/-- Beispiel: Einzahlungen 2 Mio. Euro. -/
example : genehmigungNachAbs2 (.veraeusserungEntgeltlich 10000000) 200000000 ⟨2026, 1, 1⟩ = some false ∧
    genehmigungNachAbs2 (.veraeusserungEntgeltlich 10000001) 200000000 ⟨2026, 1, 1⟩ = some true ∧
    genehmigungNachAbs2 (.darlehen false false) 0 ⟨2026, 1, 1⟩ = some true ∧
    genehmigungNachAbs2 (.darlehen true false) 0 ⟨2026, 1, 1⟩ = some false ∧
    genehmigungNachAbs2 (.erwerbEntgeltlich false) 0 ⟨2026, 1, 1⟩ = some false ∧
    genehmigungNachAbs2 .immobilienLeasing 0 ⟨2019, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.BgldGO.Haushalt
