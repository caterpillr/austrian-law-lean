import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verantwortung, Berichte und Mängel (§§ 83 bis 87 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 83 (`NOR40026476`), § 84 (`NOR40144434`), § 85 (`NOR12108982`), § 86 (`NOR40144435`), § 87 (`NOR12108984`).

* **Verantwortlich bleibt der Arbeitgeber:** Eine Sicherheitsfachkraft, ein Arbeitsmediziner oder ein Präventionszentrum nimmt ihm die Verantwortung nicht ab. Er kann sie ihnen auch nicht übertragen.
* **Jährlicher Bericht:** Sicherheitsfachkraft und Arbeitsmediziner legen dem Arbeitgeber jedes Jahr einen Bericht mit Vorschlägen vor. Er geht an die Sicherheitsvertrauenspersonen. Gibt es keine, muss ihn der Betrieb für die Beschäftigten auflegen.
* **Mängel:** Die Fachkräfte melden sie dem Arbeitgeber und dem Betriebsrat. Bei ernster und unmittelbarer Gefahr informieren sie sofort auch die betroffenen Beschäftigten.
* **Beanstandung durch das Arbeitsinspektorat:** Ohne Arbeitsschutzausschuss muss der Arbeitgeber binnen vier Wochen schriftlich Stellung nehmen.
* **Seit wann:** § 83 gilt in dieser Fassung seit 1. Jänner 2002, §§ 84 und 86 seit 1. Jänner 2013, §§ 85 und 87 seit 1. Jänner 1995. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §83` bis `§87`. Treffer gibt es nur zu §§ 83 und 84.

* **VwGH 26. 7. 2002, 98/02/0061:** Der Arbeitgeber bleibt verantwortlich, egal ob der Arbeitsmediziner angestellt oder extern ist. Ein Vertrag mit einem externen entbindet ihn nicht davon, für die Einhaltung zu sorgen.
* **VwGH 26. 7. 2002, 2001/02/0253:** Die Aufzeichnungen nach § 84 müssen so genau sein, dass Arbeitsinspektorat und Arbeitgeber die Tätigkeit kontrollieren können. Das ist keine ärztliche Tätigkeit, die Unabhängigkeit des Arztes steht dem nicht entgegen.

## Zweifel

* **Fachkraft wendet sich an das Arbeitsinspektorat:** Das Recht dazu nennt § 86 Abs 3 nur für Betriebe ohne Arbeitsschutzausschuss und nur, nachdem der Arbeitgeber die Mängel trotz Verlangens nicht beseitigt hat. Ob sie es sonst auch darf, sagt der Paragraf nicht, das Ergebnis ist `offen`.
* **Haftung der Fachkraft gegenüber Verletzten:** regeln ABGB und ASVG, nicht diese Paragrafen.
* **Frist von vier Wochen am freien Tag:** Für den nächsten Werktag spricht § 33 AVG. Ob die Stellungnahme eine Verfahrensfrist nach dem AVG hat, ist nicht geregelt, die Tage dazwischen sind `offen`.

## Nicht modelliert

* @nicht-modelliert 10008910/p83/abs1: Begriff der Präventivfachkräfte.
* @nicht-modelliert 10008910/p83/abs2/satz2: aufgehobener Absatz.
* @nicht-modelliert 10008910/p83/abs4: Bestellung je Arbeitsstätte samt Baustellen.
* @nicht-modelliert 10008910/p83/abs5: gesonderte Bestellung für Baustellen.
* @nicht-modelliert 10008910/p83/abs6/satz1: Geltung auch für Zentren.
* @nicht-modelliert 10008910/p83/abs6/satz4: Zusammenarbeit und Koordination.
* @nicht-modelliert 10008910/p83/abs7: Unterstellung unter den Arbeitgeber.
* @nicht-modelliert 10008910/p83/abs8: Gelegenheit zur Weiterbildung.
* @nicht-modelliert 10008910/p84/abs1/satz1: Aufzeichnungen über Einsatzzeit und Tätigkeiten.
* @nicht-modelliert 10008910/p84/abs1/satz2: Einsicht für die Arbeitsinspektion.
* @nicht-modelliert 10008910/p84/abs1/satz3: Übergabe der Unterlagen an Nachfolger.
* @nicht-modelliert 10008910/p85/abs1: Zusammenarbeit.
* @nicht-modelliert 10008910/p85/abs2: gemeinsame Besichtigungen.
* @nicht-modelliert 10008910/p87/abs3/satz2: Behandlung der Mängel im Ausschuss.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 83 bis 87 ASchG: Verantwortung bleibt beim Arbeitgeber, Jahresbericht, Mängel, Abberufung, Beanstandung | `verantwortung_bleibt_beim_chef`, `jahresbericht_fuer_beschaeftigte`, `gefahr_sofort_sagen`, `stellungnahme_vier_wochen`

namespace AustrianLawLean.ASchG.Praeventivpflichten

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Was der Arbeitgeber für die Betreuung getan hat. -/
inductive Betreuung where
  | fachkraefteBestellt
  | praeventionszentrum
  | unternehmermodell
  deriving DecidableEq, Repr

/-- § 83 Abs 9 Satz 1: Nimmt das dem Arbeitgeber die Verantwortung für den Arbeitnehmerschutz ab?
    * @key 10008910/p83/abs9/satz1 -/
def entlastet : Betreuung → Bool
  | .fachkraefteBestellt | .praeventionszentrum | .unternehmermodell => false

/-- § 83 Abs 9 Satz 2: Ist es wirksam, wenn der Arbeitgeber die Verantwortung für den Arbeitnehmerschutz dieser Person überträgt? Für andere Personen gilt § 9 VStG.
    * @key 10008910/p83/abs9/satz2 -/
def uebertragungWirksam (praeventivfachkraft : Bool) : Wertung := if praeventivfachkraft then .nein else .offen

/-- § 83 Abs 9 Satz 3: Gelten die Pflichten der Beschäftigten (§ 15) und die Strafen für Beschäftigte (§ 130 Abs 4) auch für diese Fachkraft? Ausdrücklich nur für betriebseigene.
    * @key 10008910/p83/abs9/satz3 -/
def pflichtenWieBeschaeftigte (betriebseigen : Bool) : Wertung := if betriebseigen then .ja else .offen

/-- § 83 Abs 6 Satz 2 und 3: Muss der Betrieb jemandem die Leitung übertragen? `gleicheArt`: Zahl der eigenen Sicherheitsfachkräfte oder der eigenen Arbeitsmediziner.
    * @key 10008910/p83/abs6/satz2
    * @key 10008910/p83/abs6/satz3 -/
def leitungNoetig (gleicheArt : Nat) : Bool := decide (2 ≤ gleicheArt)

/-- § 83 Abs 2 und § 87 Abs 1: Muss sich der Arbeitsschutzausschuss vorher damit befassen, wenn eine Fachkraft bestellt oder abberufen wird? Nur, wenn es ihn gibt.
    * @key 10008910/p83/abs2/satz1
    * @key 10008910/p87/abs1 -/
def ausschussVorher (ausschussBesteht : Bool) : Bool := ausschussBesteht

/-- Wer den jährlichen Bericht bekommt. -/
inductive Leser where
  | arbeitgeber
  | sicherheitsvertrauensperson
  | beschaeftigte
  | arbeitsinspektorat
  deriving DecidableEq, Repr

/-- § 84 Abs 3: Muss diese Stelle den jährlichen Bericht der Fachkräfte bekommen oder einsehen können? `svp`: Es gibt eine Sicherheitsvertrauensperson. `verlangt`: Das Arbeitsinspektorat verlangt ihn.
    * @key 10008910/p84/abs3 -/
def berichtFuer (svp verlangt : Bool) : Leser → Bool
  | .arbeitgeber => true
  | .sicherheitsvertrauensperson => svp
  | .beschaeftigte => !svp
  | .arbeitsinspektorat => verlangt

/-- § 84 Abs 2: Was muss die Fachkraft tun, wenn der Arbeitsschutzausschuss tagt? -/
inductive Sitzungspflicht where
  | teilnehmen
  | schriftlicherBericht
  /-- Es gibt keinen Ausschuss. -/
  | keine
  deriving DecidableEq, Repr

/-- § 84 Abs 2: Teilnehmen, außer wichtige Gründe hindern daran. Dann ist ein schriftlicher Bericht zu schicken.
    * @key 10008910/p84/abs2 -/
def sitzung (ausschussBesteht wichtigerHinderungsgrund : Bool) : Sitzungspflicht :=
  if !ausschussBesteht then .keine else if wichtigerHinderungsgrund then .schriftlicherBericht else .teilnehmen

/-- § 85 Abs 3: Wer ist zu gemeinsamen Besichtigungen beizuziehen? Sicherheitsvertrauensperson und Betriebsrat, soweit es sie gibt.
    * @key 10008910/p85/abs3 -/
def beiBesichtigung (svp betriebsrat : Bool) : Bool × Bool := (svp, betriebsrat)

/-- Wer von einem Mangel erfährt. -/
inductive Adressat where
  /-- Arbeitgeber oder die sonst verantwortliche Person. -/
  | arbeitgeber
  | betriebsrat
  | betroffeneBeschaeftigte
  deriving DecidableEq, Repr

/-- § 86 Abs 1 und 2: Muss die Fachkraft diesen Mangel mitteilen? `ernstUndUnmittelbar`: ernste und unmittelbare Gefahr für Sicherheit oder Gesundheit. Dann muss sie es unverzüglich tun und Maßnahmen vorschlagen. Bei anderen Mängeln nennt § 86 die Beschäftigten nicht.
    * @key 10008910/p86/abs1
    * @key 10008910/p86/abs2 -/
def mitteilen (ernstUndUnmittelbar : Bool) : Adressat → Wertung
  | .arbeitgeber | .betriebsrat => .ja
  | .betroffeneBeschaeftigte => if ernstUndUnmittelbar then .ja else .offen

/-- § 86 Abs 3: Hat die Fachkraft das Recht, sich an das Arbeitsinspektorat zu wenden? `erfolglosVerlangt`: Sie hält die Maßnahmen für zu wenig und hat vom Arbeitgeber erfolglos verlangt, die Mängel zu beseitigen.
    * @key 10008910/p86/abs3 -/
def anArbeitsinspektorat (ausschussBesteht erfolglosVerlangt : Bool) : Wertung :=
  if !ausschussBesteht && erfolglosVerlangt then .ja else .offen

/-- § 87 Abs 2: Muss das Arbeitsinspektorat dem Arbeitgeber schriftlich mitteilen, was es an der Arbeit einer Fachkraft beanstandet, bevor es eine Strafanzeige nach § 130 erstattet?
    * @key 10008910/p87/abs2 -/
def beanstandungVorAnzeige (fachkraftErfuelltAufgabenNicht : Bool) : Bool := fachkraftErfuelltAufgabenNicht

/-- Was der Arbeitgeber nach einer solchen Beanstandung tun muss. -/
inductive Reaktion where
  /-- Den Arbeitsschutzausschuss unverzüglich einberufen. -/
  | ausschussEinberufen
  /-- Schriftlich Stellung nehmen, letzter Tag ohne Verschiebung bei einem freien Tag. -/
  | stellungnahmeBis (tag : Datum)
  deriving DecidableEq, Repr

/-- § 87 Abs 3 und 4: Wie muss der Arbeitgeber auf die Beanstandung reagieren? `mitteilung`: Tag, an dem er sie bekommt.
    * @key 10008910/p87/abs3/satz1
    * @key 10008910/p87/abs4 -/
def reaktion (ausschussBesteht : Bool) (mitteilung : Datum) : Reaktion :=
  if ausschussBesteht then .ausschussEinberufen else .stellungnahmeBis (mitteilung.plusTage 28)

/-- § 87 Abs 4: Ist die Stellungnahme an diesem Tag noch rechtzeitig? -/
def stellungnahmeRechtzeitig (mitteilung abgegeben : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (mitteilung.plusTage 28) abgegeben

/-- **Der Chef bleibt verantwortlich:** Er kann sich nicht auf die Sicherheitsfachkraft, das Zentrum oder den eigenen Kurs ausreden. Die Verantwortung kann er auch nicht an die Fachkraft abgeben. -/
theorem verantwortung_bleibt_beim_chef :
    entlastet .fachkraefteBestellt = false ∧ entlastet .praeventionszentrum = false ∧ entlastet .unternehmermodell = false ∧ uebertragungWirksam true = .nein ∧ uebertragungWirksam false = .offen := by decide

/-- **Angestellte Fachkraft:** Für sie gelten dieselben Pflichten wie für andere Beschäftigte. Für externe steht das nicht im Gesetz. -/
theorem angestellte_fachkraft_wie_beschaeftigte : pflichtenWieBeschaeftigte true = .ja ∧ pflichtenWieBeschaeftigte false = .offen := by decide

/-- **Mehrere eigene Fachkräfte:** Ab zwei derselben Art muss eine die Leitung haben. -/
theorem leitung_ab_zwei : leitungNoetig 1 = false ∧ leitungNoetig 2 = true := by decide

/-- **Bestellen und abberufen:** Gibt es einen Arbeitsschutzausschuss, muss er vorher damit befasst werden. -/
theorem ausschuss_vor_abberufung : ausschussVorher true = true ∧ ausschussVorher false = false := by decide

/-- **Jahresbericht:** Er geht an die Sicherheitsvertrauensperson. Gibt es keine, dürfen ihn alle Beschäftigten einsehen. Das Arbeitsinspektorat bekommt ihn auf Verlangen. -/
theorem jahresbericht_fuer_beschaeftigte :
    berichtFuer false false .beschaeftigte = true ∧ berichtFuer true false .beschaeftigte = false ∧ berichtFuer true false .sicherheitsvertrauensperson = true ∧ berichtFuer false false .sicherheitsvertrauensperson = false ∧ berichtFuer true true .arbeitsinspektorat = true ∧ berichtFuer true false .arbeitsinspektorat = false ∧ berichtFuer false false .arbeitgeber = true := by decide

/-- **Sitzung des Ausschusses:** Die Fachkraft nimmt teil oder schickt einen schriftlichen Bericht. -/
theorem fachkraft_in_der_sitzung : sitzung true false = .teilnehmen ∧ sitzung true true = .schriftlicherBericht ∧ sitzung false false = .keine := by decide

/-- **Gemeinsame Besichtigung:** Sicherheitsvertrauensperson und Betriebsrat sind dabei, wenn es sie gibt. -/
theorem vertreter_bei_besichtigung : beiBesichtigung true true = (true, true) ∧ beiBesichtigung true false = (true, false) ∧ beiBesichtigung false true = (false, true) := by decide

/-- **Gefahr:** Bei ernster und unmittelbarer Gefahr müssen die Fachkräfte sofort auch die betroffenen Beschäftigten warnen. -/
theorem gefahr_sofort_sagen :
    mitteilen true .betroffeneBeschaeftigte = .ja ∧ mitteilen false .betroffeneBeschaeftigte = .offen ∧ mitteilen false .arbeitgeber = .ja ∧ mitteilen false .betriebsrat = .ja ∧ mitteilen true .arbeitgeber = .ja := by decide

/-- **Zum Arbeitsinspektorat:** Beseitigt der Chef Mängel nicht, darf sich die Fachkraft an das Arbeitsinspektorat wenden, wenn es keinen Arbeitsschutzausschuss gibt. -/
theorem fachkraft_darf_melden : anArbeitsinspektorat false true = .ja ∧ anArbeitsinspektorat false false = .offen ∧ anArbeitsinspektorat true true = .offen := by decide

/-- **Beanstandung:** Das Arbeitsinspektorat schreibt zuerst dem Arbeitgeber. Vom 1. März 2027 an hat er bis 29. März Zeit für eine Stellungnahme. Das ist der Ostermontag, der Tag danach ist deshalb offen. Mit Ausschuss muss er diesen sofort einberufen. -/
theorem stellungnahme_vier_wochen :
    beanstandungVorAnzeige true = true ∧ beanstandungVorAnzeige false = false ∧ reaktion false ⟨2027, 3, 1⟩ = .stellungnahmeBis ⟨2027, 3, 29⟩ ∧ reaktion true ⟨2027, 3, 1⟩ = .ausschussEinberufen ∧
    stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧ stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧ stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧ stellungnahmeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = .ja ∧ stellungnahmeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 31⟩ = .nein := by decide +kernel

end AustrianLawLean.ASchG.Praeventivpflichten
