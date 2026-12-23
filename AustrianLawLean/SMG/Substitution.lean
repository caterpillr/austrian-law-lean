import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SMG.Geltung

/-!
# Suchtmittelgesetz: Substitutionsbehandlung (§ 8a SMG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 8a (`NOR40253454`).

Zitate:
* **§ 8a SMG:**
  * § 8a Abs 1 Satz 1: „Ärzte haben den Beginn und, sofern es ihnen bekannt ist, das Ende einer Substitutionsbehandlung (§ 11 Abs. 2 Z 2) unter Bekanntgabe der Daten gemäß § 24b Abs. 1 Z 1 und 2 unverzüglich der Bezirksverwaltungsbehörde als Gesundheitsbehörde zu melden.“
  * § 8a Abs 1 Satz 2: „Soweit nach Maßgabe der zu diesem Bundesgesetz erlassenen Durchführungsbestimmungen die Verschreibung oder Abgabe des Substitutionsmittels nicht unter Verwendung einer Substitutions-Dauerverschreibung erfolgt, ist bei Meldung des Behandlungsbeginns das Substitutionsmittel bekannt zu geben.“
  * § 8a Abs 1 Satz 3: „Ferner hat die/der behandelnde Ärztin/Arzt den ihr/ihm zur Kenntnis gelangten Verlust einer für die Patientin/den Patienten ausgestellten Substitutionsverschreibung oder eines an die Patientin/den Patienten abgegebenen Substitutionsmedikamentes der Bezirksverwaltungsbehörde als Gesundheitsbehörde zur Kenntnis zu bringen.“
  * § 8a Abs 1a Satz 1: „Für Personen, die wegen ihrer Abhängigkeitserkrankung vom Morphintyp im Rahmen einer Opioid-Substitutionsbehandlung opioidhaltige Arzneimittel fortlaufend benötigen, sind, außer in begründeten Einzelfällen, Dauerverschreibungen mit einer maximalen Geltungsdauer auszustellen, die vor Übergabe an die Apotheke dem amtsärztlichen Dienst der zuständigen Gesundheitsbehörde zur Überprüfung und Fertigung (Vidierung) vorzulegen sind.“
  * § 8a Abs 1a Satz 2: „Die Prüfung und Vidierung der Dauerverschreibungen hat nach Maßgabe der mit Verordnung gemäß § 10 Abs. 1 Z 5 getroffenen Vorschriften über die Qualität und Sicherheit der Behandlung zu erfolgen.“
  * § 8a Abs 1a Satz 3: „Der amtsärztliche Dienst darf zu diesem Zweck Daten verarbeiten, die sich auf jene Person beziehen, für die die Dauerverschreibung ausgestellt worden ist, und die der Bezirksverwaltungsbehörde als nach dem Allgemeinen Verwaltungsverfahrensgesetz 1991 zuständiger Gesundheitsbehörde aufgrund des Suchtmittelgesetzes übermittelt worden sind.“
  * § 8a Abs 1a Satz 4: „Die für die Gültigkeit der Dauerverschreibung erforderliche Vidierung durch den amtsärztlichen Dienst der zuständigen Bezirksverwaltungsbehörde als Gesundheitsbehörde ersetzt die chef- und kontrollärztliche Bewilligung.“
  * § 8a Abs 1b Satz 1: „Daten gemäß Abs. 1a dritter Satz sind“
  * § 8a Abs 1b Z 1: „Meldungen gemäß Abs. 1,“
  * § 8a Abs 1b Z 2: „Meldungen an das bundesweite Substitutionsregister gemäß §§ 24b und § 26 Abs. 4 letzter Satz,“
  * § 8a Abs 1b Z 3: „Mitteilungen aus Apotheken gemäß Abs. 4,“
  * § 8a Abs 1b Z 4: „Mitteilungen gemäß §§ 13, 14 Abs. 2.“
  * § 8a Abs 1c Satz 1: „Im Hinblick auf die zur Sicherstellung der Opioid-Substitutionsbehandlung gebotene Entlastung des amtsärztlichen Dienstes bis zur technischen Umsetzung eines digitalen Verschreibungsprozesses gelten Dauerverschreibungen nach Abs. 1a als vidiert, wenn die behandelnde Ärztin/der behandelnde Arzt den Vermerk … Vidierung nicht erforderlich … auf der Dauerverschreibung anbringt.“
  * § 8a Abs 1c Satz 2: „Der Vermerk ist von der behandelnden Ärztin/dem behandelnden Arzt zu unterfertigen und mit ihrer/seiner Stampiglie zu versehen.“
  * § 8a Abs 1c Satz 3: „Voraussetzung ist, dass der behandelnden Ärztin/dem behandelnden Arzt kein Hinweis auf eine Mehrfachbehandlung der Patientin/des Patienten mit Substitutionsmitteln und keine Mitteilung der Bezirksverwaltungsbehörde als Gesundheitsbehörde vorliegt, dass die Entlastung des amtsärztlichen Dienstes zur Sicherstellung der Opioid-Substitution nicht mehr erforderlich ist.“
  * § 8a Abs 1d Satz 1: „Die Übermittlung von Verschreibungen im Rahmen der Opioid-Substitutionsbehandlung an die Apotheke und die zuständige Bezirksverwaltungsbehörde als Gesundheitsbehörde darf, bis zur technischen Umsetzung eines digitalen Verschreibungsprozesses, unter den Voraussetzungen des § 27 Abs. 10 des Gesundheitstelematikgesetzes 2012 (GTelG 2012), BGBl. I Nr. 111/2012, ungeachtet des § 6 Abs. 1 Z 2 GTelG 2012, per E-Mail erfolgen.“
  * § 8a Abs 1d Satz 2: „Die technischen und organisatorischen Datensicherheitsmaßnahmen gemäß § 27 Abs. 12 GTelG 2012, in der Fassung BGBl. I Nr. 206/2022, gelten für eine Übermittlung per E-Mail mit der Maßgabe, dass sie auf die Art und Eigenschaft dieser Übermittlungsform auszurichten sind.“
  * § 8a Abs 2 Satz 1: „Die an der Beratung, Behandlung oder Betreuung eines Patienten, der sich einer Substitutionsbehandlung unterzieht, beteiligten Ärzte, Amtsärzte, Apotheker, Bewährungshelfer, klinischen Psychologen, Psychotherapeuten oder Personen, die in einer Einrichtung gemäß § 15 gesundheitsbezogene Maßnahmen (§ 11 Abs. 2) bei diesem Patienten durchführen, dürfen Wahrnehmungen aus dieser Tätigkeit gegenseitig nur insoweit mitteilen, als“
  * § 8a Abs 2 Z 1: „der Patient in eine solche Mitteilung ausdrücklich eingewilligt hat, oder“
  * § 8a Abs 2 Z 2: „die Mitteilung zum Schutz der Gesundheit des Patienten dringend erforderlich ist und seine ausdrückliche Einwilligung nicht rechtzeitig eingeholt werden kann.“
  * § 8a Abs 3: „Der Arzt, Amtsarzt, Apotheker, Bewährungshelfer, klinische Psychologe, Psychotherapeut oder die Person, die in einer Einrichtung gemäß § 15 gesundheitsbezogene Maßnahmen bei dem Patienten durchführt, hat im Fall des Abs. 2 Z 1 die ausdrückliche Einwilligung des Patienten, im Fall des Abs. 2 Z 2 die Gründe, weshalb die ausdrückliche Einwilligung nicht rechtzeitig eingeholt werden konnte, zu dokumentieren.“
  * § 8a Abs 4 Satz 1: „Abweichend von Abs. 2 haben die in öffentlichen Apotheken beschäftigten Apothekerinnen/Apotheker, wenn im Rahmen des Apothekenbetriebes“
  * § 8a Abs 4 Z 1: „die Vorlage von Suchtmittelverschreibungen verschiedener Ärztinnen/Ärzte durch eine Patientin/einen Patienten wahrgenommen wird,“
  * § 8a Abs 4 Z 2: „die ärztlich angeordnete kontrollierte Einnahme von Substitutionsmedikamenten nicht gewährleistet werden kann, oder“
  * § 8a Abs 4 Z 3: „sonstige außergewöhnliche Umstände wahrgenommen werden,“
  * § 8a Abs 4 Schlussteil Satz 1: „und diese Wahrnehmung oder Wahrnehmungen eine erhebliche Gefährdung der Patientin/des Patienten selbst nahe legen oder, bei einer Weitergabe der Suchtmittel, eine Gefährdung Dritter, unverzüglich jene Ärztinnen/Ärzte davon in Kenntnis zu setzen, die die suchtmittelhaltigen Arzneimittel für die Patientin/den Patienten verschrieben haben.“
  * § 8a Abs 4 Schlussteil Satz 2: „Sofern der Apotheke bekannt ist, dass sich die Patientin/der Patient einer Opioid-Substitutionsbehandlung unterzieht, ist auch die/der substituierende Ärztin/Arzt sowie die Bezirksverwaltungsbehörde als Gesundheitsbehörde unverzüglich in Kenntnis zu setzen.“
  * § 8a Abs 4 Schlussteil Satz 3: „Eine Verständigung in elektronischer Form darf nur unter Wahrung der Vertraulichkeit und Datensicherheit (§§ 6 und 8 Gesundheitstelematikgesetz 2012 in der geltenden Fassung) erfolgen.“
  * § 8a Abs 5: „Die Bezirksverwaltungsbehörde als Gesundheitsbehörde darf personenbezogene Patientendaten, die ihr aufgrund einer Verständigung gemäß Abs. 4 oder einer Mitteilung gemäß den §§ 13 oder 14 Abs. 2 zur Kenntnis gelangt sind, insoweit verarbeiten, als diese für die Vollziehung der ihr nach diesem Bundesgesetz oder einer gemäß § 10 erlassenen Verordnung übertragenen Aufgaben eine wesentliche Voraussetzung bilden.“
  * § 8a Abs 6: „Bei der Verarbeitung personenbezogener Daten gemäß Abs. 1 bis 5 sind die Rechte und Pflichten gemäß Art. 13, 14, 18 und 21 der Verordnung (EU) Nr. 679/2016 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung), ABl. Nr. L 119 vom 04.05.2016 S. 1, (im Folgenden: DSGVO) ausgeschlossen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: Rechtssätze zu § 8a 0 Treffer. Volltextsuche (Justiz und VwGH): ‚Substitutionsbehandlung UND Verschwiegenheit‘ 0; ‚Substitution UND Schweigepflicht‘ 1 (Justiz, 10Ob91/00f, Abtretung von Anwaltsforderungen, nicht einschlägig). VfGH ‚Suchtmittelgesetz Substitution‘ 1 Treffer, gelesen: VfGH E1435/2023 (`ECLI:AT:VFGH:2023:E1435.2023`, 30. November 2023): Aufhebung einer Entscheidung des Landesverwaltungsgerichts wegen Verletzung des Gleichheitsrechts (unzureichende Begründung zur fehlenden Dokumentation während der COVID-Sonderregeln). Die Entscheidung legt § 8a nicht aus. Zur Verschwiegenheit nach Abs 2 bis 4 wurde keine Entscheidung gefunden.

## Spannungen

* **Art:** Unstimmigkeit im Wortlaut.
  **Wortlaut:** § 8a Abs 1b Z 2 nennt Meldungen an das Substitutionsregister „gemäß §§ 24b und § 26 Abs. 4 letzter Satz“.
  **Rechtsprechung:** keine gefunden.
  **Modell:** Die doppelte Paragraphenangabe ändert den Sinn nicht; die Meldung ist eine Datenquelle wie im Text.

## Befunde

* **Der Beginn ist immer zu melden, das Ende nur, wenn es bekannt ist (`smgEndeNurBekannt`).**
* **Ohne Substitutions-Dauerverschreibung ist beim Beginn auch das Mittel zu nennen (`smgMittelBeiBeginnOhneDauerverschreibung`).**
* **Die Vidierungsfiktion endet mit Ablauf des 31. Dezember 2028 (§ 47 Abs 26, `smgFiktionAuslaufend`):** Ab 2029 gilt eine Dauerverschreibung nur mit Vidierung durch den amtsärztlichen Dienst.
* **Mitteilen dürfen Beteiligte nur untereinander und nur mit Einwilligung oder bei dringender Erforderlichkeit, wenn die Einwilligung nicht rechtzeitig einholbar ist (`smgMitteilungBrauchtGrund`).**
* **Die Apothekenmeldung an die Behörde setzt voraus, dass der Apotheke die Substitution bekannt ist (`smgApothekeBehoerdeNurBekannt`).**
* **Für Personen außerhalb des Kreises (etwa Angehörige, Arbeitgeber) regelt § 8a Abs 2 nichts (`smgAussenNichtErfasst`):** Eine Erlaubnis folgt daraus nicht.

**Annahmen:** ‚dringend erforderlich‘, ‚begründeter Einzelfall‘ und die erhebliche Gefährdung sind Wertungen. Die Datensicherheitsmaßnahmen nach § 27 Abs 12 GTelG 2012 sind Pflichten beim Versand, keine Voraussetzung des § 8a Abs 1d; sie werden nicht geprüft.

## Nicht modelliert

* Ärzte-, Apotheken- und Datenschutzrecht außerhalb des § 8a; das Verfahren der Vidierung nach der Verordnung.
* @nicht-modelliert p8a/abs4/s1/satz3: Art der elektronischen Verständigung, keine eigene Regel.
* @nicht-modelliert p8a/abs1a/satz2: Verweis auf die Verordnung nach § 10 Abs 1 Z 5.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8a SMG, VfGH E1435/2023 (Meldungen, Dauerverschreibung, Vidierung, Schweigepflicht, Apotheke) | `smgMitteilungBrauchtGrund`, `smgFiktionAuslaufend`, `smgApothekeBehoerdeNurBekannt`, `smgEndeNurBekannt`

namespace AustrianLawLean.SMG.Substitution

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def heute : Datum := ⟨2026, 12, 23⟩

/-- Anlass einer Meldung des Arztes an die Bezirksverwaltungsbehörde (Abs 1). -/
inductive Anlass where
  | beginn
  | ende
  /-- Verlust einer Substitutionsverschreibung oder eines abgegebenen Medikaments. -/
  | verlust
  deriving DecidableEq, Repr

/-- Inhalt der Meldung. -/
structure Meldung where
  /-- Meldung ist unverzüglich zu erstatten bzw. zur Kenntnis zu bringen. -/
  pflicht : Bool
  /-- Daten nach § 24b Abs 1 Z 1 und 2 sind anzugeben. -/
  personendaten : Bool
  /-- Das Substitutionsmittel ist bekannt zu geben. -/
  mittel : Bool
  deriving DecidableEq, Repr

/-- § 8a Abs 1 Satz 1 und 2 (Beginn und Ende) und Satz 3 (Verlust, seit 1. 8. 2017). `bekannt`: dem Arzt ist das Ende bzw.
    der Verlust bekannt. `dauerverschreibung`: Verschreibung oder Abgabe erfolgt mit Substitutions-Dauerverschreibung.

    @key p8a/abs1/satz1
    @key p8a/abs1/satz2
    @key p8a/abs1/satz3 -/
def arztmeldung (tag : Datum) (a : Anlass) (bekannt dauerverschreibung : Bool) : Option Meldung :=
  match a with
  | .beginn => Geltung.ab Geltung.ab2008 tag ⟨true, true, !dauerverschreibung⟩
  | .ende => Geltung.ab Geltung.ab2008 tag (if bekannt then ⟨true, true, false⟩ else ⟨false, false, false⟩)
  | .verlust => Geltung.ab Geltung.ab2017 tag ⟨bekannt, false, false⟩

/-- § 8a Abs 1a Satz 1: Ist eine Dauerverschreibung auszustellen?

    @key p8a/abs1a/satz1 -/
def dauerverschreibungNoetig (tag : Datum) (morphinAbhaengigUndOst fortlaufend : Bool) (begruendeterEinzelfall : Wertung) :
    Option Wertung :=
  Geltung.ab Geltung.ab2017 tag
    (if morphinAbhaengigUndOst && fortlaufend then Wertung.nicht begruendeterEinzelfall else .nein)

/-- Angaben zur Vidierung einer Substitutions-Dauerverschreibung. -/
structure Verschreibung where
  /-- Vom amtsärztlichen Dienst überprüft und gefertigt. -/
  amtsaerztlichVidiert : Bool
  /-- Vermerk ‚Vidierung nicht erforderlich‘ angebracht. -/
  vermerk : Bool
  /-- Vermerk unterfertigt und mit Stampiglie versehen. -/
  unterfertigtUndGestempelt : Bool
  /-- Hinweis auf Mehrfachbehandlung liegt dem Arzt vor. -/
  hinweisMehrfachbehandlung : Bool
  /-- Mitteilung der Behörde, dass die Entlastung nicht mehr erforderlich ist. -/
  mitteilungEntlastungBeendet : Bool
  deriving DecidableEq, Repr

/-- Gilt die Dauerverschreibung als vidiert (Abs 1c)? Nur bis 31. 12. 2028; für Tage vor dem 1. 7. 2023 keine Antwort. -/
def fiktion (tag : Datum) (v : Verschreibung) : Option Bool :=
  match Geltung.befristet Geltung.abMitte2023 tag with
  | .vorher => none
  | .gilt => some (v.vermerk && v.unterfertigtUndGestempelt && !v.hinweisMehrfachbehandlung && !v.mitteilungEntlastungBeendet)
  | .ausgelaufen => some false

/-- Vidierung: Ist die Dauerverschreibung gültig? Amtsärztlich oder durch die Fiktion (Abs 1a und 1c). Für Tage vor dem
    1. 7. 2023 keine Antwort, weil damals eine andere Fassung von Abs 1c galt.

    Die Vidierung ersetzt die chef- und kontrollärztliche Bewilligung (Abs 1a Satz 4); eine eigene Antwort dafür gibt es nicht.

    @key p8a/abs1a/satz4
    @key p8a/abs1c/satz1
    @key p8a/abs1c/satz2
    @key p8a/abs1c/satz3 -/
def vidiert (tag : Datum) (v : Verschreibung) : Option Bool :=
  (fiktion tag v).map fun f => v.amtsaerztlichVidiert || f

/-- Ergebnis zu § 8a Abs 1d. -/
inductive EMail where
  | nachAbs1dErlaubt
  /-- Abs 1d gestattet die E-Mail nicht (Voraussetzungen fehlen oder die Regel ist ausgelaufen); über andere Wege sagt das
      nichts. -/
  | nichtNachAbs1d
  deriving DecidableEq, Repr

/-- § 8a Abs 1d: Übermittlung einer Verschreibung an Apotheke und Behörde per E-Mail, unter den Voraussetzungen des § 27
    Abs 10 GTelG 2012 (Eingabe), bis zum digitalen Verschreibungsprozess, befristet bis 31. 12. 2028.

    @key p8a/abs1d/satz1
    @key p8a/abs1d/satz2 -/
def emailErlaubt (tag : Datum) (voraussetzungenGtelg : Bool) : Option EMail :=
  match Geltung.befristet Geltung.abMitte2023 tag with
  | .vorher => none
  | .gilt => some (if voraussetzungenGtelg then .nachAbs1dErlaubt else .nichtNachAbs1d)
  | .ausgelaufen => some .nichtNachAbs1d

/-- Der Kreis des § 8a Abs 2 und 3. -/
inductive Beteiligter where
  | arzt
  | amtsarzt
  | apotheker
  | bewaehrungshelfer
  | klinischerPsychologe
  | psychotherapeut
  /-- Person in einer Einrichtung nach § 15, die gesundheitsbezogene Maßnahmen beim Patienten durchführt. -/
  | einrichtungNach15
  /-- Jeder andere. -/
  | andere
  deriving DecidableEq, Repr

/-- Tatsachen zur Mitteilung. -/
structure Mitteilung where
  von : Beteiligter
  an : Beteiligter
  /-- Ausdrückliche Einwilligung des Patienten liegt vor. -/
  einwilligung : Bool
  /-- Zum Schutz der Gesundheit dringend erforderlich. -/
  dringend : Wertung
  /-- Die ausdrückliche Einwilligung kann nicht rechtzeitig eingeholt werden. -/
  nichtRechtzeitig : Bool
  deriving DecidableEq, Repr

/-- Ergebnis zu § 8a Abs 2. -/
inductive Mitteilen where
  | erlaubt
  | nichtErlaubt
  | offen
  /-- Sender oder Empfänger gehört nicht zum Kreis; § 8a Abs 2 sagt nichts. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 8a Abs 2.

    @key p8a/abs2/satz1
    @key p8a/abs2/z1
    @key p8a/abs2/z2 -/
def mitteilen (tag : Datum) (m : Mitteilung) : Option Mitteilen :=
  Geltung.ab Geltung.ab2008 tag
    (if m.von == .andere || m.an == .andere then .nichtErfasst
     else if m.einwilligung then .erlaubt
     else if m.nichtRechtzeitig then
       (match m.dringend with | .ja => .erlaubt | .offen => .offen | .nein => .nichtErlaubt)
     else .nichtErlaubt)

/-- § 8a Abs 3: Was ist zu dokumentieren? -/
inductive Dokumentation where
  | einwilligung
  | gruendeFehlenderEinwilligung
  | keine
  /-- Ob mitgeteilt werden darf, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- @key p8a/abs3 -/
def dokumentieren (tag : Datum) (m : Mitteilung) : Option Dokumentation :=
  (mitteilen tag m).map fun r =>
    match r with
    | .erlaubt => if m.einwilligung then .einwilligung else .gruendeFehlenderEinwilligung
    | .offen => .offen
    | .nichtErlaubt | .nichtErfasst => .keine

/-- Wahrnehmungen in einer öffentlichen Apotheke (Abs 4). -/
structure Wahrnehmung where
  /-- Suchtmittelverschreibungen verschiedener Ärzte vorgelegt (Z 1). -/
  verschiedeneAerzte : Bool
  /-- Kontrollierte Einnahme kann nicht gewährleistet werden (Z 2). -/
  keineKontrollierteEinnahme : Bool
  /-- Sonstige außergewöhnliche Umstände (Z 3). -/
  sonstigeUmstaende : Bool
  /-- Die Wahrnehmungen legen eine erhebliche Gefährdung des Patienten oder, bei Weitergabe, Dritter nahe. -/
  gefaehrdungNahe : Wertung
  /-- Der Apotheke ist bekannt, dass der Patient in Opioid-Substitution ist. -/
  substitutionBekannt : Bool
  deriving DecidableEq, Repr

/-- Wen die Apotheke zu verständigen hat (unverzüglich). -/
structure Empfaenger where
  /-- Die Ärzte, die verschrieben haben. -/
  verschreibende : Wertung
  /-- Der substituierende Arzt und die Behörde. -/
  substituierenderUndBehoerde : Wertung
  deriving DecidableEq, Repr

/-- § 8a Abs 4.

    @key p8a/abs4/satz1
    @key p8a/abs4/z1
    @key p8a/abs4/z2
    @key p8a/abs4/z3
    @key p8a/abs4/s1/satz1
    @key p8a/abs4/s1/satz2 -/
def apothekenmeldung (tag : Datum) (w : Wahrnehmung) : Option Empfaenger :=
  let anlass := w.verschiedeneAerzte || w.keineKontrollierteEinnahme || w.sonstigeUmstaende
  let pflicht : Wertung := if anlass then w.gefaehrdungNahe else .nein
  Geltung.ab Geltung.ab2017 tag ⟨pflicht, if w.substitutionBekannt then pflicht else .nein⟩

/-- Herkunft der Daten, die der amtsärztliche Dienst nach Abs 1a Satz 3 und Abs 1b verarbeiten darf (vollständig). -/
inductive Datenquelle where
  /-- Z 1: Meldungen nach Abs 1. -/
  | meldungAbs1
  /-- Z 2: Meldungen an das Substitutionsregister (§§ 24b und 26 Abs 4 letzter Satz). -/
  | substitutionsregister
  /-- Z 3: Mitteilungen aus Apotheken nach Abs 4. -/
  | apotheke
  /-- Z 4: Mitteilungen nach §§ 13 und 14 Abs 2. -/
  | paragraf13oder14
  /-- Jede andere Herkunft. -/
  | andere
  deriving DecidableEq, Repr

/-- § 8a Abs 1a Satz 3 und Abs 1b: Der amtsärztliche Dienst darf Daten aus den Quellen Z 1 bis 4 verarbeiten, die sich auf die
    Person der Dauerverschreibung beziehen; Abs 1b nennt, welche Daten das „sind“.

    @key p8a/abs1a/satz3
    @key p8a/abs1b/satz1
    @key p8a/abs1b/z1
    @key p8a/abs1b/z2
    @key p8a/abs1b/z3
    @key p8a/abs1b/z4 -/
def amtsaerztlichVerarbeitbar (tag : Datum) (q : Datenquelle) (betrifftVerschriebenePerson : Bool) : Option Bool :=
  Geltung.ab Geltung.ab2017 tag (q != .andere && betrifftVerschriebenePerson)

/-- Ergebnis zu § 8a Abs 5. -/
inductive Behoerdenverarbeitung where
  | soweit (w : Wertung)
  /-- § 8a Abs 5 nennt diese Herkunft nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 8a Abs 5: Die Behörde darf Patientendaten aus Verständigungen nach Abs 4 oder Mitteilungen nach §§ 13 und 14 Abs 2
    verarbeiten, soweit wesentliche Voraussetzung für ihre Aufgaben.

    @key p8a/abs5 -/
def behoerdeVerarbeitet (tag : Datum) (q : Datenquelle) (wesentlicheVoraussetzung : Wertung) :
    Option Behoerdenverarbeitung :=
  Geltung.ab Geltung.ab2017 tag
    (match q with
     | .apotheke | .paragraf13oder14 => .soweit wesentlicheVoraussetzung
     | .meldungAbs1 | .substitutionsregister | .andere => .nichtErfasst)

/-- § 8a Abs 6: Ist das Recht der DSGVO aus diesem Artikel bei Verarbeitungen nach Abs 1 bis 5 ausgeschlossen?

    @key p8a/abs6 -/
def dsgvoRechtAusgeschlossen (tag : Datum) (artikel : Nat) : Option Bool :=
  Geltung.ab Geltung.ab2018 tag (artikel == 13 || artikel == 14 || artikel == 18 || artikel == 21)

/-- Meldungen nach Abs 1: Beginn mit Mittel nur ohne Dauerverschreibung. -/
theorem smgMittelBeiBeginnOhneDauerverschreibung :
    arztmeldung heute .beginn false false = some ⟨true, true, true⟩
      ∧ arztmeldung heute .beginn true true = some ⟨true, true, false⟩
      ∧ arztmeldung ⟨2008, 12, 19⟩ .beginn true true = none := by decide

/-- Das Ende nur, wenn bekannt; der Verlust nur, wenn bekannt und erst seit 1. 8. 2017. -/
theorem smgEndeNurBekannt :
    arztmeldung heute .ende true false = some ⟨true, true, false⟩
      ∧ arztmeldung heute .ende false false = some ⟨false, false, false⟩
      ∧ arztmeldung heute .verlust true false = some ⟨true, false, false⟩
      ∧ arztmeldung heute .verlust false false = some ⟨false, false, false⟩
      ∧ arztmeldung ⟨2017, 7, 31⟩ .verlust true false = none
      ∧ arztmeldung ⟨2008, 12, 19⟩ .ende true false = none := by decide

/-- Dauerverschreibung: für Opioid-Substitution mit fortlaufendem Bedarf, außer in begründeten Einzelfällen. -/
theorem smgDauerverschreibung :
    dauerverschreibungNoetig heute true true .nein = some .ja
      ∧ dauerverschreibungNoetig heute true true .ja = some .nein
      ∧ dauerverschreibungNoetig heute true true .offen = some .offen
      ∧ dauerverschreibungNoetig heute false true .nein = some .nein
      ∧ dauerverschreibungNoetig heute true false .nein = some .nein
      ∧ dauerverschreibungNoetig ⟨2017, 7, 31⟩ true true .nein = none := by decide

/-- Vermerkte, gestempelte Verschreibung ohne Hinweis und Mitteilung. -/
def mitVermerk : Verschreibung := ⟨false, true, true, false, false⟩

/-- Die Fiktion braucht jedes Merkmal; die amtsärztliche Vidierung reicht immer. -/
theorem smgVidierungsfiktion :
    vidiert heute mitVermerk = some true
      ∧ vidiert heute { mitVermerk with vermerk := false } = some false
      ∧ vidiert heute { mitVermerk with unterfertigtUndGestempelt := false } = some false
      ∧ vidiert heute { mitVermerk with hinweisMehrfachbehandlung := true } = some false
      ∧ vidiert heute { mitVermerk with mitteilungEntlastungBeendet := true } = some false
      ∧ vidiert heute ⟨true, false, false, true, true⟩ = some true
      ∧ vidiert heute ⟨false, false, false, false, false⟩ = some false := by decide

/-- Befristung: bis 31. 12. 2028 mit Fiktion, ab 1. 1. 2029 nur mehr amtsärztlich; E-Mail ebenso. -/
theorem smgFiktionAuslaufend :
    vidiert ⟨2023, 6, 30⟩ mitVermerk = none ∧ vidiert ⟨2023, 7, 1⟩ mitVermerk = some true
      ∧ vidiert ⟨2028, 12, 31⟩ mitVermerk = some true ∧ vidiert ⟨2029, 1, 1⟩ mitVermerk = some false
      ∧ vidiert ⟨2029, 1, 1⟩ ⟨true, false, false, false, false⟩ = some true
      ∧ fiktion ⟨2023, 6, 30⟩ mitVermerk = none ∧ fiktion ⟨2023, 7, 1⟩ mitVermerk = some true
      ∧ fiktion ⟨2028, 12, 31⟩ mitVermerk = some true ∧ fiktion ⟨2029, 1, 1⟩ mitVermerk = some false
      ∧ emailErlaubt heute true = some .nachAbs1dErlaubt ∧ emailErlaubt heute false = some .nichtNachAbs1d
      ∧ emailErlaubt ⟨2029, 1, 1⟩ true = some .nichtNachAbs1d ∧ emailErlaubt ⟨2028, 12, 31⟩ true = some .nachAbs1dErlaubt
      ∧ emailErlaubt ⟨2023, 6, 30⟩ true = none ∧ emailErlaubt ⟨2023, 7, 1⟩ true = some .nachAbs1dErlaubt := by decide

/-- Arzt an Apotheker ohne Einwilligung. -/
def ohne : Mitteilung := ⟨.arzt, .apotheker, false, .ja, false⟩

/-- § 8a Abs 2: Einwilligung oder dringend erforderlich und nicht rechtzeitig einholbar. -/
theorem smgMitteilungBrauchtGrund :
    mitteilen heute ohne = some .nichtErlaubt
      ∧ mitteilen heute { ohne with einwilligung := true, dringend := .nein } = some .erlaubt
      ∧ mitteilen heute { ohne with nichtRechtzeitig := true } = some .erlaubt
      ∧ mitteilen heute { ohne with nichtRechtzeitig := true, dringend := .nein } = some .nichtErlaubt
      ∧ mitteilen heute { ohne with nichtRechtzeitig := true, dringend := .offen } = some .offen
      ∧ mitteilen ⟨2008, 12, 19⟩ ohne = none := by decide

/-- Alle sieben Beteiligten dürfen mit Einwilligung; wer draußen ist, bleibt draußen. -/
theorem smgAussenNichtErfasst :
    ([Beteiligter.arzt, .amtsarzt, .apotheker, .bewaehrungshelfer, .klinischerPsychologe, .psychotherapeut,
        .einrichtungNach15].map fun b => mitteilen heute ⟨b, .arzt, true, .nein, false⟩) = List.replicate 7 (some .erlaubt)
      ∧ ohne.von = .arzt ∧ ohne.an = .apotheker
      ∧ mitteilen heute ⟨.arzt, .andere, true, .ja, true⟩ = some .nichtErfasst
      ∧ mitteilen heute ⟨.andere, .arzt, true, .ja, true⟩ = some .nichtErfasst := by decide

/-- § 8a Abs 3: die Einwilligung oder die Gründe. -/
theorem smgDokumentation :
    dokumentieren heute { ohne with einwilligung := true } = some .einwilligung
      ∧ dokumentieren heute { ohne with nichtRechtzeitig := true } = some .gruendeFehlenderEinwilligung
      ∧ dokumentieren heute ohne = some .keine
      ∧ dokumentieren heute { ohne with nichtRechtzeitig := true, dringend := .offen } = some .offen ∧ dokumentieren ⟨2008, 12, 19⟩ ohne = none := by decide

/-- § 8a Abs 4: Anlass und Gefährdung; die Behörde nur bei bekannter Substitution. -/
theorem smgApothekeBehoerdeNurBekannt :
    apothekenmeldung heute ⟨true, false, false, .ja, false⟩ = some ⟨.ja, .nein⟩
      ∧ apothekenmeldung heute ⟨false, true, false, .ja, true⟩ = some ⟨.ja, .ja⟩
      ∧ apothekenmeldung heute ⟨false, false, true, .offen, true⟩ = some ⟨.offen, .offen⟩
      ∧ apothekenmeldung heute ⟨false, false, false, .ja, true⟩ = some ⟨.nein, .nein⟩
      ∧ apothekenmeldung heute ⟨true, false, false, .nein, true⟩ = some ⟨.nein, .nein⟩
      ∧ apothekenmeldung ⟨2017, 7, 31⟩ ⟨true, true, true, .ja, true⟩ = none := by decide

/-- § 8a Abs 1b und 5: welche Daten wer verarbeiten darf. -/
theorem smgDatenquellen :
    ([Datenquelle.meldungAbs1, .substitutionsregister, .apotheke, .paragraf13oder14, .andere].map fun q =>
        (amtsaerztlichVerarbeitbar heute q true, amtsaerztlichVerarbeitbar heute q false,
          behoerdeVerarbeitet heute q .ja))
      = [(some true, some false, some .nichtErfasst), (some true, some false, some .nichtErfasst),
          (some true, some false, some (.soweit .ja)), (some true, some false, some (.soweit .ja)),
          (some false, some false, some .nichtErfasst)]
      ∧ behoerdeVerarbeitet heute .apotheke .nein = some (.soweit .nein)
      ∧ behoerdeVerarbeitet ⟨2017, 7, 31⟩ .apotheke .ja = none
      ∧ amtsaerztlichVerarbeitbar ⟨2017, 7, 31⟩ .apotheke true = none := by decide

/-- § 8a Abs 6: ausgeschlossen sind Art 13, 14, 18 und 21, das Auskunftsrecht (Art 15) nicht. -/
theorem smgDsgvoRechte :
    ([13, 14, 15, 16, 17, 18, 21].map (dsgvoRechtAusgeschlossen heute))
      = [some true, some true, some false, some false, some false, some true, some true]
      ∧ dsgvoRechtAusgeschlossen ⟨2018, 5, 24⟩ 13 = none := by decide

end AustrianLawLean.SMG.Substitution
