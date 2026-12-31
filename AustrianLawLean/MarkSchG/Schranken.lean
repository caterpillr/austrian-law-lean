import AustrianLawLean.MarkSchG.Verletzung
import AustrianLawLean.Grundlagen.Datum

/-!
# Marke: weitere Wirkungen und Schranken (§§ 10, 12 und 13 MSchG 1970)

Ergänzt `Verletzung.lean` (dort die Tatbestände des § 10 Abs 1 und Abs 2 Satz 1, die Benutzungsarten des § 10a und die Erschöpfung
des § 10b): der Zeitpunkt der Bekanntheit (§ 10 Abs 2 Satz 2), Waren im Transit (Abs 2a), Kennzeichnungsmittel (Abs 2b), die
Schranken für Namen, beschreibende Angaben und Hinweise auf Ersatzteile (Abs 3), fremde Namen und Firmen (§ 12) und der
Markenhinweis in Nachschlagewerken (§ 13).

Fassung: RIS, MSchG (Gesetzesnummer `10002180`): § 10 (`NOR40209564`), § 12 (`NOR12041061`), § 13 (`NOR40209566`).

Zitate:
* **§ 10 Abs 2 Satz 2 MSchG:** „Die Bekanntheit der älteren Marke muss spätestens am Tag der Anmeldung der jüngeren Marke,
  gegebenenfalls am prioritäts- oder zeitrangbegründenden Tag, oder im Entstehungszeitpunkt des jüngeren sonstigen Kennzeichenrechts
  vorgelegen sein.“
* **§ 10 Abs 2a MSchG:** „Unbeschadet älterer Rechte ist der Inhaber einer eingetragenen Marke auch berechtigt, Dritten zu untersagen,
  im geschäftlichen Verkehr Waren ins Inland zu verbringen, ohne die Waren in den zollrechtlich freien Verkehr zu überführen, wenn die
  Waren, einschließlich ihrer Verpackung, aus Drittstaaten stammen und ohne Zustimmung eine Marke aufweisen, die mit der für derartige
  Waren eingetragenen Marke gleich ist oder in ihren wesentlichen Aspekten nicht von dieser Marke zu unterscheiden ist. Diese
  Berechtigung des Markeninhabers erlischt, wenn während eines Verfahrens, das der Feststellung dient, ob eine eingetragene Marke
  verletzt wurde, und das gemäß der Verordnung (EU) Nr. 608/2013 zur Durchsetzung der Rechte geistigen Eigentums durch die
  Zollbehörden, ABl. Nr. L 181 vom 29.06.2013 S. 15, eingeleitet wurde, der zollrechtliche Anmelder oder der Besitzer der Waren
  nachweist, dass der Inhaber der eingetragenen Marke nicht berechtigt ist, das Inverkehrbringen der Waren im endgültigen
  Bestimmungsland zu untersagen.“
* **§ 10 Abs 3 MSchG:** „Die eingetragene Marke gewährt ihrem Inhaber nicht das Recht, einem Dritten zu verbieten, 1. den Namen oder
  die Adresse des Dritten, wenn es sich bei diesem um eine natürliche Person handelt, 2. Zeichen oder Angaben ohne
  Unterscheidungskraft oder über die Art, die Beschaffenheit, die Menge, die Bestimmung, den Wert, die geografische Herkunft oder die
  Zeit der Herstellung der Ware oder der Erbringung der Dienstleistung oder über andere Merkmale der Ware oder Dienstleistung, 3. die
  Marke zu Zwecken der Identifizierung von oder zum Verweis auf Waren oder Dienstleistungen als die des Inhabers dieser Marke,
  insbesondere wenn die Benutzung der Marke als Hinweis auf die Bestimmung einer Ware oder einer Dienstleistung, beispielsweise als
  Zubehör oder Ersatzteil, erforderlich ist, im geschäftlichen Verkehr zu benutzen, sofern dies den anständigen Gepflogenheiten in
  Gewerbe und Handel entspricht.“
* **§ 12 MSchG:** „Niemand darf ohne Zustimmung des Berechtigten den Namen, die Firma oder die besondere Bezeichnung des Unternehmens
  eines anderen zur Kennzeichnung von Waren oder Dienstleistungen benutzen.“
* **§ 13 MSchG:** „Erweckt die Wiedergabe einer eingetragenen Marke in einem Wörterbuch, Lexikon oder ähnlichem Nachschlagewerk in
  gedruckter oder elektronischer Form den Eindruck, als sei sie eine Gattungsbezeichnung der Waren oder Dienstleistungen, für die sie
  eingetragen ist, so hat der Verleger des Werkes auf Verlangen des Inhabers der Marke sicherzustellen, dass der Wiedergabe der Marke
  unverzüglich, bei Druckererzeugnissen spätestens bei einer Neuauflage des Werkes, der Hinweis beigefügt wird, dass es sich um eine
  eingetragene Marke handelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

Die §§ 10 und 13 gelten in der heutigen Fassung seit 14. Jänner 2019 (§ 81c Abs 1: § 10 Abs 2 bis 3, § 13). Die Funktionen zu § 10
Abs 2a, 2b und 3 und zu § 13 antworten für frühere Handlungen mit offen. § 12 ist unverändert (`NOR12041061`).

## Annahmen

* Die Merkmale (Gleichheit, Drittstaatsware, anständige Gepflogenheiten) sind Wertungen oder Tatsachen des Aufrufs.
* § 10 Abs 3 Z 1 bis 3 nennt Zwecke der Benutzung; ob eine Angabe wirklich beschreibend ist, gibt der Aufruf vor.

## Nicht modelliert

* Die Wahrung älterer Rechte (Vorbehalt in Abs 1, 2a) und andere Anspruchsgrundlagen (UWG, Namensrecht nach § 43 ABGB) bleiben außen vor.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 12, 13 MSchG 1970 | `eigener_name_nur_fuer_natuerliche_personen`, `ohne_anstaendige_gepflogenheiten_keine_schranke`, `transitrecht_erlischt_nur_mit_nachweis`

namespace AustrianLawLean.MarkSchG.Schranken

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Ab diesem Tag gilt die heutige Fassung von § 10 Abs 2 bis 3 und § 13. -/
def fassungsbeginn : Datum := ⟨2019, 1, 14⟩

/-- § 10 Abs 2 Satz 2: War die Marke schon am maßgeblichen Tag bekannt? Maßgeblich ist der Anmeldetag der jüngeren Marke, ein
    Prioritäts- oder Zeitrangtag davor oder der Entstehungstag des jüngeren Kennzeichenrechts. `bekanntSeit` ist der Tag, seit dem die
    Marke bekannt ist (`none`: nicht festgestellt).
    @key 10002180/p10/abs2/satz2 -/
def bekanntAmMassgeblichenTag (bekanntSeit : Option Datum) (massgeblich : Datum) : Wertung :=
  match bekanntSeit with
  | none => .offen
  | some s => ofBool (Datum.le s massgeblich)

/-- Die Zollsituation nach § 10 Abs 2a. -/
structure Transit where
  /-- Handlung im geschäftlichen Verkehr: Waren ins Inland verbringen. -/
  geschaeftlich : Bool
  /-- Ohne Überführung in den zollrechtlich freien Verkehr. -/
  nichtInFreienVerkehr : Bool
  /-- Waren samt Verpackung aus einem Drittstaat. -/
  ausDrittstaat : Bool
  /-- Ohne Zustimmung eine Marke, die gleich oder in den wesentlichen Aspekten nicht unterscheidbar ist, für derartige Waren. -/
  gleichesZeichenOhneZustimmung : Wertung
  /-- Das Verfahren zur Feststellung der Verletzung nach der Verordnung (EU) Nr. 608/2013 läuft. -/
  zollverfahrenLaeuft : Bool
  /-- In diesem Verfahren ist nachgewiesen, dass der Inhaber das Inverkehrbringen im Bestimmungsland nicht untersagen darf. -/
  nachweisBestimmungsland : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 2a: Darf der Inhaber das Verbringen untersagen? `nein` heißt nur: nicht nach Abs 2a.
    @key 10002180/p10/abs2a/satz1
    @key 10002180/p10/abs2a/satz2 -/
def transitVerbot (tag : Datum) (t : Transit) : Wertung :=
  if Datum.lt tag fassungsbeginn then .offen
  else if !(t.geschaeftlich && t.nichtInFreienVerkehr && t.ausDrittstaat) then .nein
  else if t.zollverfahrenLaeuft && t.nachweisBestimmungsland then .nein
  else t.gleichesZeichenOhneZustimmung

/-- Das Recht erlischt nur, wenn das Verfahren läuft und der Nachweis erbracht ist. -/
theorem transitrecht_erlischt_nur_mit_nachweis (tag : Datum) (t : Transit) (ht : Datum.lt tag fassungsbeginn = false)
    (hg : t.geschaeftlich = true) (hf : t.nichtInFreienVerkehr = true) (hd : t.ausDrittstaat = true)
    (hm : t.gleichesZeichenOhneZustimmung = .ja) :
    transitVerbot tag t = .nein ↔ (t.zollverfahrenLaeuft = true ∧ t.nachweisBestimmungsland = true) := by
  unfold transitVerbot
  cases hz : t.zollverfahrenLaeuft <;> cases hn : t.nachweisBestimmungsland <;> simp [ht, hg, hf, hd, hm]

/-- § 10 Abs 2b: Kennzeichnungsmittel (Verpackung, Etiketten, Echtheitsnachweise und dergleichen). `gefahrDerVerletzung`: es besteht
    die Gefahr, dass sie für Waren benutzt werden und die Benutzung die Rechte nach Abs 1 oder 2 verletzt; `anbringen`: das Zeichen
    (gleich oder ähnlich) anbringen; `anbietenOderHandeln`: anbieten, in Verkehr bringen, für diese Zwecke besitzen, ein- oder ausführen.
    @key 10002180/p10/abs2b/satz1
    @key 10002180/p10/abs2b/z1
    @key 10002180/p10/abs2b/z2 -/
def kennzeichnungsmittelVerbot (tag : Datum) (gefahrDerVerletzung : Wertung) (geschaeftlich anbringen anbietenOderHandeln : Bool) :
    Wertung :=
  if Datum.lt tag fassungsbeginn then .offen
  else und gefahrDerVerletzung (ofBool (geschaeftlich && (anbringen || anbietenOderHandeln)))

/-- Der Zweck, zu dem der Dritte die Angabe oder die Marke benutzt (§ 10 Abs 3). -/
inductive Zweck where
  /-- Z 1: eigener Name oder eigene Adresse; `natuerlichePerson`: der Dritte ist ein Mensch. -/
  | eigenerNameOderAdresse (natuerlichePerson : Bool)
  /-- Z 2: Zeichen oder Angaben ohne Unterscheidungskraft oder über Merkmale der Ware oder Dienstleistung. -/
  | beschreibend
  /-- Z 3: Hinweis auf Waren des Markeninhabers, etwa als Zubehör oder Ersatzteil. -/
  | verweisAufInhaberWare
  /-- Ein anderer Zweck. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 10 Abs 3: Kann der Inhaber dem Dritten diese Benutzung im geschäftlichen Verkehr nicht verbieten? `ja`: die Schranke greift.
    `nein` heißt nur: diese Schranke hilft nicht (bei einem anderen Zweck bleibt das Verbotsrecht nach Abs 1 und 2 zu prüfen).
    `anstaendig`: die Benutzung entspricht den anständigen Gepflogenheiten in Gewerbe und Handel.
    @key 10002180/p10/abs3/satz1
    @key 10002180/p10/abs3/z1
    @key 10002180/p10/abs3/z2
    @key 10002180/p10/abs3/z3
    @key 10002180/p10/abs3/s1 -/
def schranke (tag : Datum) (z : Zweck) (anstaendig : Wertung) : Wertung :=
  if Datum.lt tag fassungsbeginn then .offen
  else match z with
    | .eigenerNameOderAdresse natuerlich => if natuerlich then anstaendig else .nein
    | .beschreibend => anstaendig
    | .verweisAufInhaberWare => anstaendig
    | .sonst => .nein

/-- Den eigenen Namen oder die Adresse deckt Z 1 nur bei einer natürlichen Person. -/
theorem eigener_name_nur_fuer_natuerliche_personen (tag : Datum) (w : Wertung) (h : Datum.lt tag fassungsbeginn = false) :
    schranke tag (.eigenerNameOderAdresse false) w = .nein := by
  simp [schranke, h]

/-- Ohne anständige Gepflogenheiten greift keine der drei Schranken. -/
theorem ohne_anstaendige_gepflogenheiten_keine_schranke (tag : Datum) (z : Zweck) (h : Datum.lt tag fassungsbeginn = false) :
    schranke tag z .nein = .nein := by
  cases z <;> simp [schranke, h]

/-- § 12: Darf der Name, die Firma oder die besondere Unternehmensbezeichnung eines anderen zur Kennzeichnung benutzt werden? Mit
    Zustimmung beantwortet § 12 nichts (offen), sonst nein.
    @key 10002180/p12/t1 -/
def fremdeBezeichnungNachParagraf12 (zurKennzeichnung zustimmungDesBerechtigten : Bool) : Wertung :=
  if zurKennzeichnung && !zustimmungDesBerechtigten then .nein else .offen

/-- Die Form eines Nachschlagewerks. -/
inductive Werk where
  | gedruckt
  | elektronisch
  deriving DecidableEq, Repr

/-- Bis wann der Verleger den Hinweis beifügen lassen muss. -/
inductive Hinweisfrist where
  /-- Keine Pflicht nach § 13. -/
  | keinePflicht
  /-- Unverzüglich. -/
  | unverzueglich
  /-- Spätestens bei einer Neuauflage des gedruckten Werks. -/
  | spaetestensNeuauflage
  /-- Vor dem 14. Jänner 2019: nicht gerechnet. -/
  | offen
  deriving DecidableEq, Repr

/-- § 13: Pflicht des Verlegers. `gattungseindruck`: die Wiedergabe erweckt den Eindruck einer Gattungsbezeichnung; `verlangt`: der
    Inhaber verlangt den Hinweis.
    @key 10002180/p13/t1 -/
def hinweispflicht (tag : Datum) (w : Werk) (gattungseindruck verlangt : Bool) : Hinweisfrist :=
  if Datum.lt tag fassungsbeginn then .offen
  else if gattungseindruck && verlangt then
    match w with
    | .gedruckt => .spaetestensNeuauflage
    | .elektronisch => .unverzueglich
  else .keinePflicht

/-- Beispiele: Bekanntheit beidseitig am maßgeblichen Tag; Transit; Kennzeichnungsmittel; Schranken; § 12 und § 13. -/
example :
    let t : Datum := ⟨2027, 1, 4⟩
    let alt : Datum := ⟨2019, 1, 13⟩
    let tr : Transit := ⟨true, true, true, .ja, false, false⟩
    bekanntAmMassgeblichenTag (some ⟨2020, 3, 1⟩) ⟨2020, 3, 1⟩ = .ja ∧
    bekanntAmMassgeblichenTag (some ⟨2020, 3, 2⟩) ⟨2020, 3, 1⟩ = .nein ∧ bekanntAmMassgeblichenTag none t = .offen ∧
    transitVerbot t tr = .ja ∧ transitVerbot t { tr with geschaeftlich := false } = .nein ∧
    transitVerbot t { tr with nichtInFreienVerkehr := false } = .nein ∧ transitVerbot t { tr with ausDrittstaat := false } = .nein ∧
    transitVerbot t { tr with gleichesZeichenOhneZustimmung := .offen } = .offen ∧
    transitVerbot t { tr with zollverfahrenLaeuft := true } = .ja ∧
    transitVerbot t { tr with nachweisBestimmungsland := true } = .ja ∧
    transitVerbot t { tr with zollverfahrenLaeuft := true, nachweisBestimmungsland := true } = .nein ∧
    transitVerbot alt tr = .offen ∧ transitVerbot fassungsbeginn tr = .ja ∧
    kennzeichnungsmittelVerbot t .ja true true false = .ja ∧ kennzeichnungsmittelVerbot t .ja true false true = .ja ∧
    kennzeichnungsmittelVerbot t .ja true false false = .nein ∧ kennzeichnungsmittelVerbot t .ja false true true = .nein ∧
    kennzeichnungsmittelVerbot t .nein true true true = .nein ∧ kennzeichnungsmittelVerbot alt .ja true true true = .offen ∧
    schranke t (.eigenerNameOderAdresse true) .ja = .ja ∧ schranke t .beschreibend .ja = .ja ∧
    schranke t .verweisAufInhaberWare .ja = .ja ∧ schranke t .sonst .ja = .nein ∧ schranke t .beschreibend .offen = .offen ∧
    schranke alt .beschreibend .ja = .offen ∧ schranke fassungsbeginn .beschreibend .ja = .ja ∧
    fremdeBezeichnungNachParagraf12 true false = .nein ∧ fremdeBezeichnungNachParagraf12 true true = .offen ∧
    fremdeBezeichnungNachParagraf12 false false = .offen ∧
    hinweispflicht t .gedruckt true true = .spaetestensNeuauflage ∧ hinweispflicht t .elektronisch true true = .unverzueglich ∧
    hinweispflicht t .gedruckt false true = .keinePflicht ∧ hinweispflicht t .gedruckt true false = .keinePflicht ∧
    hinweispflicht alt .gedruckt true true = .offen ∧ hinweispflicht fassungsbeginn .gedruckt true true = .spaetestensNeuauflage := by
  decide

/-- Erster Tag der Fassung (14. Jänner 2019) und der Tag davor. -/
example :
    kennzeichnungsmittelVerbot ⟨2019, 1, 13⟩ .ja true true false = .offen ∧
    kennzeichnungsmittelVerbot ⟨2019, 1, 14⟩ .ja true true false = .ja ∧
    schranke ⟨2019, 1, 13⟩ .beschreibend .ja = .offen ∧ schranke ⟨2019, 1, 14⟩ .beschreibend .ja = .ja := by decide

end AustrianLawLean.MarkSchG.Schranken
