import AustrianLawLean.UbG.Geltung
import AustrianLawLean.UbG.Kontrolle

/-!
# Datenverarbeitung durch Arzt, Sicherheitsbehörde, Abteilungsleiter und Gericht (§§ 39a bis 39e UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 39a (`NOR40245879`), § 39b (`NOR40245880`), § 39c (`NOR40254151`), § 39d (`NOR40245890`), § 39e (`NOR40245891`);
vor dem 14. Juli 2023: § 39c (`NOR40245889`).

Zitate:
* **§ 39a UbG:** Abs 1: „Die in § 8 Abs. 1 genannten Ärzte sind ermächtigt, den in § 8 Abs. 3 genannten Personen und Stellen die zur Abklärung, ob die betroffene Person in anderer Weise als durch Unterbringung ausreichend medizinisch behandelt oder betreut werden kann, erforderlichen Informationen zur Identität der betroffenen Person sowie über ihre Krankheit und ihren Betreuungsbedarf zu übermitteln.“ Abs 2: „Die in § 8 Abs. 3 Z 1 genannten Personen sind zur Geheimhaltung der nach Abs. 1 erhaltenen Informationen über die Krankheit der betroffenen Person und ihren Betreuungsbedarf verpflichtet. Die in § 8 Abs. 3 Z 2 und 3 genannten Stellen dürfen diese Informationen nur zur Abklärung, ob die Betreuung übernommen werden kann, sowie zur Betreuung der betroffenen Person verarbeiten und müssen diese, wenn sie die Betreuung nicht übernehmen, unverzüglich löschen.“
* **§ 39b UbG:** Abs 1: „Die die Amtshandlung nach § 9 durchführenden Organe des öffentlichen Sicherheitsdienstes dürfen dem in § 8 Abs. 1 genannten Arzt und dem in § 9 Abs. 4 genannten örtlichen Rettungsdienst die erforderlichen Informationen zur Identität der betroffenen Person übermitteln sowie über ihre Wahrnehmungen im Zuge der Amtshandlung berichten. Sie haben den Bericht im Sinn des § 9 Abs. 6 sowie die Bescheinigung im Sinn des § 8 unverzüglich dem Abteilungsleiter zur Aufnahme in die Krankengeschichte zu übermitteln.“ Abs 2: „Der Bericht sowie die Bescheinigung dürfen weiters für ein den Patienten betreffendes gerichtliches Unterbringungs-, Erwachsenenschutz-, Pflegschafts- oder Strafverfahren, ein gerichtliches Strafverfahren im Zusammenhang mit der Amtshandlung nach § 9 sowie für die Überprüfung der Rechtmäßigkeit und Ordnungsmäßigkeit der Amtshandlung verarbeitet werden.“ Abs 3: „Die Sicherheitsbehörde, der die Amtshandlung nach § 9 zuzurechnen ist, darf Informationen über das Vorliegen einer psychischen Krankheit der betroffenen Person und einer damit im Zusammenhang stehenden ernstlichen und erheblichen Gefährdung des Lebens oder der Gesundheit anderer den bezüglich der betroffenen Person zur Prüfung der Verlässlichkeit für den Bereich des Waffen-, Schieß-, Munitions- und Sprengmittelwesens oder des Luftfahrt- oder Eisenbahnwesens zuständigen Behörden übermitteln, wenn“ Z 1: „die Information über ein das Leben und die Gesundheit anderer gefährdendes Verhalten ohne den Hinweis auf das Vorliegen einer psychischen Krankheit zur Prüfung der Eignung bzw. Verlässlichkeit der betroffenen Person nicht ausreichend erscheint und“ Z 2: „sie vom Gericht die Mitteilung erhalten haben, dass die Unterbringung nach § 20 Abs. 1 für zulässig erklärt worden ist.“ Abs 4: „Die Sicherheitsbehörde, der die Amtshandlung nach § 9 zuzurechnen ist, darf Informationen über das Vorliegen einer psychischen Krankheit der betroffenen Person und einer damit im Zusammenhang stehenden ernstlichen und erheblichen Gefährdung des Lebens oder der Gesundheit anderer Personen der zur Prüfung der Eignung für den Bereich des Führerscheinwesens zuständigen Behörde übermitteln, wenn diese Gefahr beim Lenken eines Kraftfahrzeuges auf einer Straße mit öffentlichem Verkehr aufgetreten ist und zusätzlich die Voraussetzungen des Abs. 3 Z 1 und 2 gegeben sind.“ Abs 5: „Die Mitteilungen dürfen von den nach Abs. 3 und 4 informierten Behörden nur zur Beurteilung der Eignung bzw. Verlässlichkeit verwendet werden.“
* **§ 39c UbG:** Abs 1: „Für die Datenverarbeitung durch den Abteilungsleiter im Rahmen der Abklärung bei der Aufnahmeuntersuchung, ob die betroffene Person in anderer Weise als durch Unterbringung ausreichend medizinisch behandelt oder betreut werden kann, ist § 39a anzuwenden.“ Abs 2: „Der Abteilungsleiter hat der Verständigung des Gerichts nach § 17“ Z 1: „die ärztliche Bescheinigung nach § 8,“ Z 2: „den Bericht der Organe des öffentlichen Sicherheitsdienstes über die Amtshandlung nach § 9 Abs. 6,“ Z 3: „eine maschinschriftliche Ausfertigung des ärztlichen Zeugnisses (§ 10 Abs. 1) sowie allenfalls“ Z 4: „ein maschinschriftliche Ausfertigung des zweiten ärztlichen Zeugnisses (§ 10 Abs. 3)“ „anzuschließen.“ Abs 3: „Im Rahmen seiner Bemühung um eine angemessene soziale und psychiatrische Betreuung des Patienten außerhalb der psychiatrischen Abteilung (§§ 10 Abs. 5 und 32b Abs. 3) kann der Abteilungsleiter mit Einwilligung des Patienten Angehörigen und Einrichtungen, die ihn betreuen können, die zur Beurteilung der Betreuungsübernahme erforderlichen Informationen zur Identität des Patienten sowie über dessen Krankheit und Betreuungsbedarf erteilen. Verfügt der Patient nicht über die erforderliche Entscheidungsfähigkeit, so ist die Zustimmung seines gewählten oder gesetzlichen Vertreters einzuholen. Die Einrichtungen dürfen diese Informationen nur zur Abklärung, ob die Betreuung übernommen werden kann, sowie zur Betreuung des Patienten verarbeiten und müssen diese, wenn sie die Betreuung nicht übernehmen, unverzüglich löschen.“ Abs 4: „Wenn einem Abteilungsleiter nach § 9 Abs. 6 ein Betretungs- und Annäherungsverbot gemäß § 38a Abs. 1 SPG oder eine einstweilige Verfügung nach §§ 382b, 382c und 382d EO mitgeteilt wurde, hat er die vorführende oder die nächste Sicherheitsdienststelle von dem Umstand, dass die betroffene Person nicht untergebracht wird, unverzüglich zu verständigen.“ Abs 5: „Der Abteilungsleiter hat die vorführende oder die nächste Sicherheitsdienststelle von dem Umstand, dass die betroffene Person nicht untergebracht wird, überdies dann unverzüglich zu verständigen, wenn er annimmt, dass die betroffene Person das Leben oder die Gesundheit anderer gegenwärtig und erheblich gefährdet; dies hat er in der Verständigung darzulegen.“
* **§ 39d UbG:** Abs 1: „Der Abteilungsleiter hat von der Aufhebung der Unterbringung unverzüglich die vorführende oder die nächste Sicherheitsdienststelle zu verständigen, wenn“ Z 1: „die Voraussetzungen des § 39c Abs. 4 und 5 vorliegen oder“ Z 2: „der Patient der Abteilung eigenmächtig ferngeblieben ist und der Abteilungsleiter die Voraussetzungen des § 3 weiterhin für gegeben erachtet oder“ Z 3: „der Patient außerhalb der psychiatrischen Abteilung behandelt wurde, der Abteilungsleiter die Voraussetzungen des § 3 weiterhin für gegeben erachtet und der Patient nicht freiwillig in die psychiatrische Abteilung zurückkehrt.“ Abs 2: „Der Abteilungsleiter hat in der Verständigung zu begründen, weshalb er annimmt, dass die Voraussetzungen des § 39c Abs. 5 oder des § 3 vorliegen. Nimmt der Abteilungsleiter an, dass die Voraussetzungen des § 39c Abs. 5 oder des § 3 nicht mehr vorliegen, so hat er hievon die Sicherheitsdienststelle zu verständigen.“
* **§ 39e UbG:** Abs 2: „Im Rahmen der Amtshilfe darf das Gericht nur Auskünfte über den Gesundheitszustand des Patienten für ein den Patienten betreffendes gerichtliches Unterbringungs-, Erwachsenenschutz-, Pflegschafts- oder Strafverfahren, ein gerichtliches Strafverfahren im Zusammenhang mit der Amtshandlung nach § 9 sowie für die Überprüfung der Rechtmäßigkeit und Ordnungsmäßigkeit der Amtshandlung erteilen.“ Abs 3: „Das Gericht hat von der vorläufigen Zulässigkeit der Unterbringung (§ 20 Abs. 1) die Sicherheitsbehörde, der die Amtshandlung der Vorführung zuzurechnen ist (§ 9), zu verständigen.“ Abs 4: „Beschlüsse, mit denen das Gericht eine Unterbringung, eine Bewegungseinschränkung, eine Einschränkung des Verkehrs mit der Außenwelt oder eine Beschränkung anderer Rechte für unzulässig erklärt, hat es dem Bundesminister für Soziales, Gesundheit, Pflege und Konsumentenschutz in pseudonymisierter Form zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Materialien:** ErläutRV 1527 BlgNR 27. GP, Zu § 39b: die Führerscheinbehörde nur als Mittellösung, übermittelt werden nur Angaben, nicht die Unterlagen. Zu § 39d: Verständigung, wenn ‚ein Betretungs- und
Annäherungsverbot … mitgeteilt wurde oder er annimmt‘, dass eine Gefährdung besteht.

## Rechtsprechung

Abgefragt: RIS (Justiz) nach Norm und im Volltext „§ 39b UbG“ (0 Treffer); VwGH, VfGH, LVwG nach den Normen §§ 39b, 39c, 39d ohne Treffer. §§ 39a, 39e: nach Norm (Justiz) ohne Treffer.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 39d Abs 1 Z 1 „die Voraussetzungen des § 39c Abs. 4 und 5“.** Kumulativ oder je für sich? Gelesen wird je für sich (ErläutRV, oben): Abs 4 und Abs 5 sind zwei selbständige Gründe.
  Die kumulative Lesart würde die Verständigung bei einem mitgeteilten Verbot ohne angenommene Gefährdung entfallen lassen.
* **§ 39e Abs 4 nennt Behandlungen nicht.** Beschlüsse, die eine medizinische Behandlung für unzulässig erklären, stehen nicht in der Aufzählung; die Begriffe „Bewegungseinschränkung“ und
  „Einschränkung des Verkehrs mit der Außenwelt“ sind die der alten Fassung (§§ 33, 34 sprechen heute von Beschränkung der Bewegungsfreiheit und Kontakten zur Außenwelt).

## Befunde

* **Die Sicherheitsbehörde darf nach Abs 3 nur unter beiden Bedingungen mitteilen** (`ubgDaten_waffen_beide_bedingungen`), an die Führerscheinbehörde zusätzlich nur bei Gefahr beim Lenken (`ubgDaten_fuehrerschein_braucht_lenken`).
* **Vom Nicht-Aufnehmen wird die Polizei nur in den Fällen der Abs 4 und 5 verständigt** (`ubgDaten_nichtaufnahme_beispiele`); § 39d Abs 1 nennt zusätzlich Fernbleiben und Behandlung außerhalb.
* **§ 39b Abs 2 hat kein „nur“, § 39e Abs 2 schon** (`ubgDaten_zweck_mit_und_ohne_nur`).

**Annahmen:**

* Übergang nach § 42 Abs 5 Z 4: maßgeblich ist der Tag der Verarbeitung. Die §§ 39b, 39d, 39e sind in ihrer heutigen Fassung seit 1. Juli 2023 gleich, § 39c Abs 3 in der Fassung vor dem 14. Juli 2023 verwies auf § 32b Abs 1 (ohne Folge für die Rechnung).
* ‚Nicht nach dieser Bestimmung‘ (`.nichtNachDieserBestimmung`) sagt nur, dass die Vorschrift nicht ermächtigt; andere Rechtsgrundlagen sind nicht geprüft.
* Die Befunde der Behörden (Krankheit, Gefährdung, Eignung) sind Wertungen.

## Nicht modelliert

* § 39e Abs 1 (Akteneinsicht nach § 219 ZPO), § 39e Abs 4 Satz 2 (Zweckbindung beim Bundesminister), § 39c Abs 6 (§ 80 Abs 1 StPO).
* Ob die Sicherheitsdienststelle bei freiwilligem Verbleiben etwas erfährt (ErläutRV: nicht), andere Gesetze (SPG, DSG, DSGVO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39a bis 39e UbG (wer darf wem was übermitteln) | `ubgDaten_arzt_beispiele`, `ubgDaten_pflichten_beispiele`, `ubgDaten_organe_beispiele`, `ubgDaten_zweck_mit_und_ohne_nur`, `ubgDaten_waffen_beide_bedingungen`, `ubgDaten_fuehrerschein_braucht_lenken`, `ubgDaten_verwendung_nur_eignung`, `ubgDaten_anlagen_beispiele`, `ubgDaten_betreuung_beispiele`, `ubgDaten_nichtaufnahme_beispiele`, `ubgDaten_aufhebung_beispiele`, `ubgDaten_gericht_beispiele`, `ubgDaten_uebergang`

namespace AustrianLawLean.UbG.Datenweitergabe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Geltung (Zeitlich anwendenDaten)
open AustrianLawLean.UbG.Kontrolle (ErsteEntscheidung)

/-- Ob eine Verarbeitung nach der geprüften Bestimmung erlaubt ist. -/
inductive Erlaubnis where
  /-- Die Bestimmung erlaubt sie. -/
  | erlaubt
  /-- Die Bestimmung erlaubt sie nicht (andere Rechtsgrundlagen sind nicht geprüft). -/
  | nichtNachDieserBestimmung
  /-- Die Bestimmung sagt es nicht oder die Tatsachen sind offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Aus einer Wertung der Voraussetzungen. -/
def Erlaubnis.ofWertung : Wertung → Erlaubnis
  | .ja => .erlaubt
  | .nein => .nichtNachDieserBestimmung
  | .offen => .offen

/-! ## Der Arzt und der Abteilungsleiter bei der Abklärung (§ 39a, § 39c Abs 1) -/

/-- Die Personen und Stellen des § 8 Abs 3. -/
inductive Stelle where
  /-- § 8 Abs 3 Z 1: die Person selbst, Angehörige, nahestehende und namhaft gemachte Personen. -/
  | z1
  /-- Z 2: der behandelnde Arzt oder betreuende Dienst. -/
  | z2
  /-- Z 3: der öffentlich geförderte Krisendienst. -/
  | z3
  /-- Eine andere Person oder Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Welche Angabe übermittelt werden soll. -/
inductive Angabe where
  /-- Identität der betroffenen Person. -/
  | identitaet
  /-- Krankheit. -/
  | krankheit
  /-- Betreuungsbedarf. -/
  | betreuungsbedarf
  /-- Etwas anderes. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 39a Abs 1 und § 39c Abs 1: Ermächtigung zur Übermittlung an die Personen und Stellen des § 8 Abs 3; `erforderlich`: die Angabe ist zur Abklärung erforderlich.

    @key 10002936/p39a/abs1
    @key 10002936/p39c/abs1 -/
def uebermittlung39a (verarbeitung : Option Datum) (an : Stelle) (was : Angabe) (erforderlich : Wertung) : Zeitlich Erlaubnis :=
  anwendenDaten verarbeitung (match an, was with
    | .andere, _ => .offen
    | _, .sonstige => .offen
    | _, _ => Erlaubnis.ofWertung erforderlich)

/-- Die Pflichten eines Empfängers nach § 39a Abs 2. -/
structure Empfaengerpflicht where
  /-- Geheimhaltung der Angaben über Krankheit und Betreuungsbedarf (Z 1). -/
  geheimhaltung : Bool
  /-- Verarbeitung nur zur Abklärung der Betreuungsübernahme und zur Betreuung (Z 2 und 3). -/
  zweckbindung : Bool
  /-- Unverzügliches Löschen (Z 2 und 3); `.offen`, solange die Übernahme der Betreuung offen ist. -/
  loeschen : Wertung
  deriving DecidableEq, Repr

/-- § 39a Abs 2: Pflichten der Empfänger; `uebernimmt` ob die Stelle die Betreuung übernimmt. Für die Z 1 nur Geheimhaltung, für Z 2 und 3 Zweckbindung und,
    wenn die Betreuung nicht übernommen wird, Löschung.

    @key 10002936/p39a/abs2/satz1
    @key 10002936/p39a/abs2/satz2 -/
def pflichten39a (verarbeitung : Option Datum) (an : Stelle) (uebernimmt : Wertung) : Zeitlich Empfaengerpflicht :=
  anwendenDaten verarbeitung (match an with
    | .z1 => ⟨true, false, .nein⟩
    | .andere => ⟨false, false, .nein⟩
    | _ => ⟨false, true, uebernimmt.nicht⟩)

/-! ## Sicherheitsbehörden (§ 39b) -/

/-- Wen die Organe bei der Amtshandlung informieren. -/
inductive Organempfaenger where
  /-- Der Arzt nach § 8 Abs 1. -/
  | arzt
  /-- Der örtliche Rettungsdienst nach § 9 Abs 4. -/
  | rettungsdienst
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 39b Abs 1 Satz 1: Identität (soweit erforderlich) und Wahrnehmungen an Arzt und Rettungsdienst.

    @key 10002936/p39b/abs1/satz1 -/
def organeDuerfen (verarbeitung : Option Datum) (an : Organempfaenger) (identitaetErforderlich : Wertung) (nurWahrnehmungen : Bool) : Zeitlich Erlaubnis :=
  anwendenDaten verarbeitung (match an with
    | .andere => .offen
    | _ => if nurWahrnehmungen = true then .erlaubt else Erlaubnis.ofWertung identitaetErforderlich)

/-- Die Schriftstücke, die die Organe nach § 39b Abs 1 Satz 2 dem Abteilungsleiter zu übermitteln haben. -/
inductive Unterlage where
  /-- Der Bericht nach § 9 Abs 6. -/
  | bericht
  /-- Die Bescheinigung nach § 8. -/
  | bescheinigung
  deriving DecidableEq, Repr

/-- § 39b Abs 1 Satz 2: Bericht und Bescheinigung sind, soweit sie vorliegen, unverzüglich dem Abteilungsleiter zu übermitteln.

    @key 10002936/p39b/abs1/satz2 -/
def organeHabenZuUebermitteln (verarbeitung : Option Datum) (berichtVorhanden bescheinigungVorhanden : Bool) : Zeitlich (List Unterlage) :=
  anwendenDaten verarbeitung ((if berichtVorhanden = true then [.bericht] else []) ++ (if bescheinigungVorhanden = true then [.bescheinigung] else []))

/-- Wofür Bericht und Bescheinigung (§ 39b Abs 2) oder eine Auskunft (§ 39e Abs 2) gebraucht werden. -/
inductive Zweck where
  /-- Gerichtliches Unterbringungs-, Erwachsenenschutz-, Pflegschafts- oder Strafverfahren, das den Patienten betrifft. -/
  | verfahrenDesPatienten
  /-- Gerichtliches Strafverfahren im Zusammenhang mit der Amtshandlung nach § 9. -/
  | strafverfahrenZurAmtshandlung
  /-- Überprüfung der Rechtmäßigkeit und Ordnungsmäßigkeit der Amtshandlung. -/
  | ueberpruefungDerAmtshandlung
  /-- Ein anderer Zweck. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 39b Abs 2: weitere Verarbeitung von Bericht und Bescheinigung; der Text sagt „dürfen weiters“, nicht „nur“.

    @key 10002936/p39b/abs2 -/
def weiterverarbeitung (verarbeitung : Option Datum) (z : Zweck) : Zeitlich Erlaubnis :=
  anwendenDaten verarbeitung (match z with
    | .anderer => .offen
    | _ => .erlaubt)

/-- § 39e Abs 2: Das Gericht darf im Rahmen der Amtshilfe Auskünfte über den Gesundheitszustand „nur“ für die genannten Zwecke erteilen.

    @key 10002936/p39e/abs2 -/
def amtshilfeAuskunft (verarbeitung : Option Datum) (z : Zweck) : Zeitlich Erlaubnis :=
  anwendenDaten verarbeitung (match z with
    | .anderer => .nichtNachDieserBestimmung
    | _ => .erlaubt)

/-- Die Behörden, an die die Sicherheitsbehörde nach § 39b Abs 3 und 4 mitteilen kann. -/
inductive Behoerde where
  /-- Waffen-, Schieß-, Munitions- und Sprengmittelwesen. -/
  | waffen
  /-- Luftfahrtwesen. -/
  | luftfahrt
  /-- Eisenbahnwesen. -/
  | eisenbahn
  /-- Führerscheinwesen. -/
  | fuehrerschein
  deriving DecidableEq, Repr

/-- Die Voraussetzungen der Mitteilung. -/
structure Mitteilungsfall where
  /-- Eine psychische Krankheit liegt vor. -/
  krankheit : Wertung
  /-- Damit hängt eine ernstliche und erhebliche Gefährdung des Lebens oder der Gesundheit anderer zusammen. -/
  gefaehrdung : Wertung
  /-- Abs 3 Z 1: Ohne den Hinweis auf die Krankheit erscheint die Information über das gefährdende Verhalten nicht ausreichend. -/
  ohneHinweisNichtAusreichend : Wertung
  /-- Abs 3 Z 2: Das Gericht hat mitgeteilt, dass die Unterbringung nach § 20 Abs 1 für zulässig erklärt worden ist. -/
  gerichtHatZulaessigMitgeteilt : Bool
  /-- Abs 4: Die Gefahr ist beim Lenken eines Kraftfahrzeuges auf einer Straße mit öffentlichem Verkehr aufgetreten. -/
  gefahrBeimLenken : Wertung
  deriving DecidableEq, Repr

/-- § 39b Abs 3 und 4: Mitteilung über Krankheit und Gefährdung an die Behörde; Z 1 und Z 2 kumulativ, für die Führerscheinbehörde zusätzlich die Gefahr beim Lenken.

    @key 10002936/p39b/abs3/satz1
    @key 10002936/p39b/abs3/z1
    @key 10002936/p39b/abs3/z2
    @key 10002936/p39b/abs4 -/
def mitteilung (verarbeitung : Option Datum) (an : Behoerde) (f : Mitteilungsfall) : Zeitlich Erlaubnis :=
  let grund := Wertung.und (Wertung.und f.krankheit f.gefaehrdung)
    (Wertung.und f.ohneHinweisNichtAusreichend (Wertung.ofBool f.gerichtHatZulaessigMitgeteilt))
  anwendenDaten verarbeitung (Erlaubnis.ofWertung (match an with
    | .fuehrerschein => Wertung.und grund f.gefahrBeimLenken
    | _ => grund))

/-- § 39b Abs 5: Die Behörde darf die Mitteilung nur zur Beurteilung der Eignung bzw Verlässlichkeit verwenden.

    @key 10002936/p39b/abs5 -/
def verwendung (verarbeitung : Option Datum) (zurEignungOderVerlaesslichkeit : Bool) : Zeitlich Erlaubnis :=
  anwendenDaten verarbeitung (if zurEignungOderVerlaesslichkeit = true then .erlaubt else .nichtNachDieserBestimmung)

/-! ## Der Abteilungsleiter (§ 39c Abs 2 bis 5, § 39d) -/

/-- Die Anlagen zur Verständigung des Gerichts. -/
inductive Anlage where
  /-- Z 1: die ärztliche Bescheinigung nach § 8. -/
  | bescheinigung
  /-- Z 2: der Bericht über die Amtshandlung. -/
  | bericht
  /-- Z 3: maschinschriftliche Ausfertigung des ärztlichen Zeugnisses. -/
  | erstesZeugnis
  /-- Z 4: maschinschriftliche Ausfertigung des zweiten Zeugnisses. -/
  | zweitesZeugnis
  deriving DecidableEq, Repr

/-- § 39c Abs 2: was der Verständigung nach § 17 anzuschließen ist; Bescheinigung, Bericht und zweites Zeugnis, soweit vorhanden.

    @key 10002936/p39c/abs2/satz1
    @key 10002936/p39c/abs2/z1
    @key 10002936/p39c/abs2/z2
    @key 10002936/p39c/abs2/z3
    @key 10002936/p39c/abs2/z4
    @key 10002936/p39c/abs2/s1 -/
def anlagen (verarbeitung : Option Datum) (bescheinigungVorhanden berichtVorhanden zweitesZeugnisVorhanden : Bool) : Zeitlich (List Anlage) :=
  anwendenDaten verarbeitung ((if bescheinigungVorhanden = true then [.bescheinigung] else []) ++ (if berichtVorhanden = true then [.bericht] else [])
    ++ [.erstesZeugnis] ++ (if zweitesZeugnisVorhanden = true then [.zweitesZeugnis] else []))

/-- Wen der Abteilungsleiter zur Betreuung außerhalb informieren will. -/
inductive Betreuer where
  /-- Ein Angehöriger oder eine Einrichtung, die den Patienten betreuen kann. -/
  | angehoerigerOderEinrichtung
  /-- Jemand anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Tatsachen zu § 39c Abs 3. -/
structure Betreuungsfall where
  /-- Wer die Angaben bekommen soll. -/
  an : Betreuer
  /-- Entscheidungsfähigkeit des Patienten. -/
  entscheidungsfaehig : Wertung
  /-- Einwilligung des Patienten. -/
  einwilligung : Bool
  /-- Zustimmung des gewählten oder gesetzlichen Vertreters. -/
  vertreterZustimmung : Bool
  /-- Die Angaben sind zur Beurteilung der Betreuungsübernahme erforderlich. -/
  erforderlich : Wertung
  deriving DecidableEq, Repr

/-- § 39c Abs 3 Satz 1 und 2: Der Abteilungsleiter kann mit Einwilligung des Patienten informieren; fehlt die Entscheidungsfähigkeit, mit Zustimmung des gewählten oder
    gesetzlichen Vertreters. Bei offener Fähigkeit ist offen, wessen Erklärung es braucht.

    @key 10002936/p39c/abs3/satz1
    @key 10002936/p39c/abs3/satz2 -/
def auskunft39c (verarbeitung : Option Datum) (f : Betreuungsfall) : Zeitlich Erlaubnis :=
  anwendenDaten verarbeitung (match f.an with
    | .andere => .offen
    | .angehoerigerOderEinrichtung =>
      Erlaubnis.ofWertung (Wertung.und f.erforderlich (match f.entscheidungsfaehig with
        | .ja => Wertung.ofBool f.einwilligung
        | .nein => Wertung.ofBool f.vertreterZustimmung
        | .offen => if f.einwilligung = true ∧ f.vertreterZustimmung = true then .ja
            else if f.einwilligung = false ∧ f.vertreterZustimmung = false then .nein else .offen)))

/-- § 39c Abs 3 Satz 3: Pflichten der Einrichtungen; wie § 39a Abs 2 Satz 2.

    @key 10002936/p39c/abs3/satz3 -/
def einrichtungPflichten (verarbeitung : Option Datum) (uebernimmt : Wertung) : Zeitlich Empfaengerpflicht :=
  pflichten39a verarbeitung .z2 uebernimmt

/-- Ob die Sicherheitsdienststelle zu verständigen ist. -/
structure Verstaendigung where
  /-- Ob (`.offen`: die Annahme der Gefährdung ist offen). -/
  zuVerstaendigen : Wertung
  /-- Die Verständigung hat die angenommenen Voraussetzungen zu begründen oder darzulegen. -/
  zuBegruenden : Wertung
  deriving DecidableEq, Repr

/-- § 39c Abs 4 und 5: Verständigung, wenn die Person nicht untergebracht wird und ein Verbot oder eine Verfügung mitgeteilt wurde oder eine gegenwärtige erhebliche Gefährdung
    anderer angenommen wird; bei Abs 5 ist darzulegen.

    @key 10002936/p39c/abs4
    @key 10002936/p39c/abs5 -/
def nichtaufnahme (verarbeitung : Option Datum) (nichtUntergebracht verbotMitgeteilt : Bool) (gefaehrdungAngenommen : Wertung) : Zeitlich Verstaendigung :=
  anwendenDaten verarbeitung (if nichtUntergebracht = true then ⟨Wertung.oder (Wertung.ofBool verbotMitgeteilt) gefaehrdungAngenommen, gefaehrdungAngenommen⟩
    else ⟨.nein, .nein⟩)

/-- Die Umstände der Aufhebung für § 39d. -/
structure Aufhebungsfall where
  /-- Die Unterbringung wird aufgehoben. -/
  aufgehoben : Bool
  /-- Ein Verbot oder eine Verfügung (§ 39c Abs 4) wurde mitgeteilt. -/
  verbotMitgeteilt : Bool
  /-- Gegenwärtige erhebliche Gefährdung anderer angenommen (§ 39c Abs 5). -/
  gefaehrdungAngenommen : Wertung
  /-- Der Patient ist eigenmächtig ferngeblieben. -/
  ferngeblieben : Bool
  /-- Der Patient wurde außerhalb der Abteilung behandelt. -/
  ausserhalbBehandelt : Bool
  /-- Er kehrt freiwillig zurück. -/
  kehrtFreiwilligZurueck : Bool
  /-- Der Abteilungsleiter erachtet die Voraussetzungen des § 3 weiterhin für gegeben. -/
  paragraf3Weiterhin : Wertung
  deriving DecidableEq, Repr

/-- § 39d Abs 1: Verständigung von der Aufhebung in den Fällen der Z 1 bis 3 (Z 1: Abs 4 oder Abs 5 des § 39c, je für sich); Abs 2 Satz 1: Begründung, wenn auf § 39c Abs 5 oder § 3 gestützt.

    @key 10002936/p39d/abs1/satz1
    @key 10002936/p39d/abs1/z1
    @key 10002936/p39d/abs1/z2
    @key 10002936/p39d/abs1/z3
    @key 10002936/p39d/abs2/satz1 -/
def aufhebung (verarbeitung : Option Datum) (f : Aufhebungsfall) : Zeitlich Verstaendigung :=
  let z2 := Wertung.und (Wertung.ofBool f.ferngeblieben) f.paragraf3Weiterhin
  let z3 := Wertung.und (Wertung.ofBool (f.ausserhalbBehandelt && !f.kehrtFreiwilligZurueck)) f.paragraf3Weiterhin
  let begruenden := Wertung.oder f.gefaehrdungAngenommen (Wertung.oder z2 z3)
  let zu := Wertung.oder (Wertung.ofBool f.verbotMitgeteilt) begruenden
  anwendenDaten verarbeitung (if f.aufgehoben = true then ⟨zu, begruenden⟩ else ⟨.nein, .nein⟩)

/-- § 39d Abs 2 Satz 2: Nimmt der Abteilungsleiter an, dass die Voraussetzungen nicht mehr vorliegen, hat er die Sicherheitsdienststelle davon zu verständigen (`fruherVerstaendigt`: eine Verständigung mit der Annahme ist erfolgt).

    @key 10002936/p39d/abs2/satz2 -/
def entwarnung (verarbeitung : Option Datum) (fruherVerstaendigt voraussetzungenNichtMehr : Bool) : Zeitlich Bool :=
  anwendenDaten verarbeitung (fruherVerstaendigt && voraussetzungenNichtMehr)

/-! ## Das Gericht (§ 39e) -/

/-- § 39e Abs 3: Erklärt das Gericht die Unterbringung nach § 20 Abs 1 vorläufig für zulässig, ist die Sicherheitsbehörde zu verständigen; bei Unzulässigkeit nicht nach dieser Bestimmung.

    @key 10002936/p39e/abs3 -/
def behoerdeVerstaendigen (verarbeitung : Option Datum) (e : ErsteEntscheidung) : Zeitlich Bool :=
  anwendenDaten verarbeitung (match e with
    | .vorlaeufigZulaessig _ => true
    | .unzulaessig _ => false)

/-- Worüber der Beschluss das Gericht entschieden hat. -/
inductive Massnahme where
  /-- Die Unterbringung. -/
  | unterbringung
  /-- Eine Bewegungseinschränkung. -/
  | bewegungseinschraenkung
  /-- Eine Einschränkung des Verkehrs mit der Außenwelt. -/
  | verkehrMitDerAussenwelt
  /-- Eine Beschränkung anderer Rechte. -/
  | andereRechte
  /-- Eine medizinische Behandlung. -/
  | behandlung
  deriving DecidableEq, Repr

/-- § 39e Abs 4 Satz 1: pseudonymisierte Übermittlung an den Bundesminister; nur die aufgezählten Beschlüsse, wenn für unzulässig erklärt.

    @key 10002936/p39e/abs4/satz1 -/
def anMinister (verarbeitung : Option Datum) (worueber : Massnahme) (unzulaessig : Bool) : Zeitlich Bool :=
  anwendenDaten verarbeitung (match worueber with
    | .behandlung => false
    | _ => unzulaessig)

/-! ## Sätze und Beispiele -/

/-- Der Tag, an dem die Beispiele verarbeiten. -/
def tag : Option Datum := some ⟨2024, 3, 4⟩

/-- § 39a Abs 1: Identität, Krankheit und Bedarf an die Stellen des § 8 Abs 3, soweit erforderlich. -/
theorem ubgDaten_arzt_beispiele :
    uebermittlung39a tag .z1 .krankheit .ja = .geprueft .erlaubt ∧ uebermittlung39a tag .z2 .identitaet .ja = .geprueft .erlaubt ∧
    uebermittlung39a tag .z3 .betreuungsbedarf .nein = .geprueft .nichtNachDieserBestimmung ∧ uebermittlung39a tag .z3 .krankheit .offen = .geprueft .offen ∧
    uebermittlung39a tag .andere .krankheit .ja = .geprueft .offen ∧ uebermittlung39a tag .z2 .sonstige .ja = .geprueft .offen := by
  decide

/-- § 39a Abs 2: Z 1 Geheimhaltung; Z 2 und 3 Zweckbindung, Löschung bei Nichtübernahme, offen solange die Übernahme offen ist. -/
theorem ubgDaten_pflichten_beispiele :
    pflichten39a tag .z1 .nein = .geprueft ⟨true, false, .nein⟩ ∧ pflichten39a tag .z2 .nein = .geprueft ⟨false, true, .ja⟩ ∧
    pflichten39a tag .z3 .ja = .geprueft ⟨false, true, .nein⟩ ∧ pflichten39a tag .z2 .offen = .geprueft ⟨false, true, .offen⟩ ∧
    pflichten39a tag .andere .nein = .geprueft ⟨false, false, .nein⟩ := by
  decide

/-- § 39b Abs 1: die Organe. -/
theorem ubgDaten_organe_beispiele :
    organeDuerfen tag .arzt .ja false = .geprueft .erlaubt ∧ organeDuerfen tag .rettungsdienst .nein false = .geprueft .nichtNachDieserBestimmung ∧
    organeDuerfen tag .arzt .nein true = .geprueft .erlaubt ∧ organeDuerfen tag .andere .ja true = .geprueft .offen ∧
    organeHabenZuUebermitteln tag true true = .geprueft [.bericht, .bescheinigung] ∧ organeHabenZuUebermitteln tag true false = .geprueft [.bericht] ∧
    organeHabenZuUebermitteln tag false true = .geprueft [.bescheinigung] := by
  decide

/-- § 39b Abs 2 ohne „nur“: andere Zwecke offen; § 39e Abs 2 mit „nur“: andere Zwecke nicht. -/
theorem ubgDaten_zweck_mit_und_ohne_nur :
    weiterverarbeitung tag .verfahrenDesPatienten = .geprueft .erlaubt ∧ weiterverarbeitung tag .strafverfahrenZurAmtshandlung = .geprueft .erlaubt ∧
    weiterverarbeitung tag .ueberpruefungDerAmtshandlung = .geprueft .erlaubt ∧ weiterverarbeitung tag .anderer = .geprueft .offen ∧
    amtshilfeAuskunft tag .verfahrenDesPatienten = .geprueft .erlaubt ∧ amtshilfeAuskunft tag .ueberpruefungDerAmtshandlung = .geprueft .erlaubt ∧
    amtshilfeAuskunft tag .anderer = .geprueft .nichtNachDieserBestimmung := by
  decide

/-- § 39b Abs 3: Z 1 und Z 2 kumulativ, und Krankheit und Gefährdung müssen vorliegen. -/
theorem ubgDaten_waffen_beide_bedingungen :
    mitteilung tag .waffen ⟨.ja, .ja, .ja, true, .nein⟩ = .geprueft .erlaubt ∧
    mitteilung tag .luftfahrt ⟨.ja, .ja, .nein, true, .ja⟩ = .geprueft .nichtNachDieserBestimmung ∧
    mitteilung tag .eisenbahn ⟨.ja, .ja, .ja, false, .ja⟩ = .geprueft .nichtNachDieserBestimmung ∧
    mitteilung tag .waffen ⟨.nein, .ja, .ja, true, .ja⟩ = .geprueft .nichtNachDieserBestimmung ∧
    mitteilung tag .waffen ⟨.ja, .nein, .ja, true, .ja⟩ = .geprueft .nichtNachDieserBestimmung ∧
    mitteilung tag .waffen ⟨.ja, .ja, .offen, true, .ja⟩ = .geprueft .offen := by
  decide

/-- § 39b Abs 4: Die Führerscheinbehörde erfährt es nur, wenn die Gefahr beim Lenken auftrat. -/
theorem ubgDaten_fuehrerschein_braucht_lenken :
    mitteilung tag .fuehrerschein ⟨.ja, .ja, .ja, true, .ja⟩ = .geprueft .erlaubt ∧
    mitteilung tag .fuehrerschein ⟨.ja, .ja, .ja, true, .nein⟩ = .geprueft .nichtNachDieserBestimmung ∧
    mitteilung tag .fuehrerschein ⟨.ja, .ja, .ja, false, .ja⟩ = .geprueft .nichtNachDieserBestimmung := by
  decide

/-- § 39b Abs 5: nur zur Beurteilung der Eignung bzw Verlässlichkeit. -/
theorem ubgDaten_verwendung_nur_eignung :
    verwendung tag true = .geprueft .erlaubt ∧ verwendung tag false = .geprueft .nichtNachDieserBestimmung := by
  decide

/-- § 39c Abs 2: das erste Zeugnis immer, die übrigen soweit vorhanden. -/
theorem ubgDaten_anlagen_beispiele :
    anlagen tag true true true = .geprueft [.bescheinigung, .bericht, .erstesZeugnis, .zweitesZeugnis] ∧
    anlagen tag false false false = .geprueft [.erstesZeugnis] := by
  decide

/-- § 39c Abs 3: Einwilligung bei entscheidungsfähigen, Vertreterzustimmung bei nicht entscheidungsfähigen Patienten. -/
theorem ubgDaten_betreuung_beispiele :
    auskunft39c tag ⟨.angehoerigerOderEinrichtung, .ja, true, false, .ja⟩ = .geprueft .erlaubt ∧
    auskunft39c tag ⟨.angehoerigerOderEinrichtung, .ja, false, true, .ja⟩ = .geprueft .nichtNachDieserBestimmung ∧
    auskunft39c tag ⟨.angehoerigerOderEinrichtung, .nein, true, false, .ja⟩ = .geprueft .nichtNachDieserBestimmung ∧
    auskunft39c tag ⟨.angehoerigerOderEinrichtung, .nein, false, true, .ja⟩ = .geprueft .erlaubt ∧
    auskunft39c tag ⟨.angehoerigerOderEinrichtung, .offen, true, false, .ja⟩ = .geprueft .offen ∧
    auskunft39c tag ⟨.angehoerigerOderEinrichtung, .offen, true, true, .ja⟩ = .geprueft .erlaubt ∧
    auskunft39c tag ⟨.angehoerigerOderEinrichtung, .offen, false, false, .ja⟩ = .geprueft .nichtNachDieserBestimmung ∧
    auskunft39c tag ⟨.angehoerigerOderEinrichtung, .ja, true, false, .nein⟩ = .geprueft .nichtNachDieserBestimmung ∧
    auskunft39c tag ⟨.andere, .ja, true, true, .ja⟩ = .geprueft .offen ∧
    einrichtungPflichten tag .nein = .geprueft ⟨false, true, .ja⟩ ∧ einrichtungPflichten tag .ja = .geprueft ⟨false, true, .nein⟩ ∧
    einrichtungPflichten tag .offen = .geprueft ⟨false, true, .offen⟩ := by
  decide

/-- § 39c Abs 4 und 5: nur bei Nichtaufnahme; Verbot oder angenommene Gefährdung, jedes für sich. -/
theorem ubgDaten_nichtaufnahme_beispiele :
    nichtaufnahme tag true true .nein = .geprueft ⟨.ja, .nein⟩ ∧ nichtaufnahme tag true false .ja = .geprueft ⟨.ja, .ja⟩ ∧
    nichtaufnahme tag true false .nein = .geprueft ⟨.nein, .nein⟩ ∧ nichtaufnahme tag true false .offen = .geprueft ⟨.offen, .offen⟩ ∧
    nichtaufnahme tag false true .ja = .geprueft ⟨.nein, .nein⟩ := by
  decide

/-- § 39d Abs 1: jede der drei Ziffern trägt für sich; ohne Aufhebung nichts. -/
theorem ubgDaten_aufhebung_beispiele :
    aufhebung tag ⟨true, true, .nein, false, false, false, .nein⟩ = .geprueft ⟨.ja, .nein⟩ ∧
    aufhebung tag ⟨true, false, .ja, false, false, false, .nein⟩ = .geprueft ⟨.ja, .ja⟩ ∧
    aufhebung tag ⟨true, false, .nein, true, false, false, .ja⟩ = .geprueft ⟨.ja, .ja⟩ ∧
    aufhebung tag ⟨true, false, .nein, false, true, false, .ja⟩ = .geprueft ⟨.ja, .ja⟩ ∧
    aufhebung tag ⟨true, false, .nein, false, true, true, .ja⟩ = .geprueft ⟨.nein, .nein⟩ ∧
    aufhebung tag ⟨true, false, .nein, true, false, false, .nein⟩ = .geprueft ⟨.nein, .nein⟩ ∧
    aufhebung tag ⟨true, false, .offen, false, false, false, .nein⟩ = .geprueft ⟨.offen, .offen⟩ ∧
    aufhebung tag ⟨false, true, .ja, true, true, false, .ja⟩ = .geprueft ⟨.nein, .nein⟩ ∧
    entwarnung tag true true = .geprueft true ∧ entwarnung tag true false = .geprueft false ∧ entwarnung tag false true = .geprueft false := by
  decide

/-- § 39e: Behörde nur bei vorläufiger Zulässigkeit; Minister nur bei unzulässigen Beschlüssen der aufgezählten Art, nicht bei Behandlungen. -/
theorem ubgDaten_gericht_beispiele :
    behoerdeVerstaendigen tag (.vorlaeufigZulaessig 10) = .geprueft true ∧ behoerdeVerstaendigen tag (.unzulaessig .sogleichAufheben) = .geprueft false ∧
    anMinister tag .unterbringung true = .geprueft true ∧ anMinister tag .bewegungseinschraenkung true = .geprueft true ∧
    anMinister tag .verkehrMitDerAussenwelt true = .geprueft true ∧ anMinister tag .andereRechte true = .geprueft true ∧
    anMinister tag .behandlung true = .geprueft false ∧ anMinister tag .unterbringung false = .geprueft false := by
  decide

/-- § 42 Abs 5 Z 4: am 30. Juni 2023 noch nicht die neue Fassung. -/
theorem ubgDaten_uebergang :
    verwendung (some ⟨2023, 6, 30⟩) true = .nichtNeueFassung ∧ verwendung (some ⟨2023, 7, 1⟩) true = .geprueft .erlaubt ∧
    verwendung none true = .uebergangOffen := by
  decide

/- @nicht-modelliert 10002936/p39e/abs1: Verweisung auf § 219 Abs 1 und 4 ZPO
   @nicht-modelliert 10002936/p39c/abs6: Unberührtheitsklausel zu § 80 Abs 1 StPO
   @nicht-modelliert 10002936/p39e/abs4/satz2: Zweckbindung der Aufsicht beim Bundesminister, ohne weiteres Merkmal -/

end AustrianLawLean.UbG.Datenweitergabe
