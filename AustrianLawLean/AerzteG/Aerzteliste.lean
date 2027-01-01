import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AerzteG.Berufsberechtigung

/-!
# Ärztegesetz 1998: Ärzteliste, Anmeldung, Meldepflichten (§§ 23 bis 27b, 29, 30)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 23 (aufgehoben), § 24 (`NOR40260697`), § 25 (`NOR40071962`), § 26 (`NOR40260698`), § 27
(`NOR40279703`), § 27a (`NOR40279704`), § 27b (`NOR40279705`), § 29 (`NOR40225251`), § 30 (`NOR40179651`). § 27 Abs 1, § 27a Abs 2 und § 27b Abs 2
in der Fassung des BGBl. I Nr. 65/2026 gelten seit dem Tag nach der Kundmachung (§ 254c Abs 2).

Zitate:
* **§ 27 Abs 1 ÄrzteG** (Auszug): „Die Liste ist hinsichtlich der Daten gemäß Z 1, 2, 5, 7 bis 13, 15 (§§ 62 und
  138), 16 (§ 56) und 18 öffentlich“.
* **§ 27 Abs 10:** „Erfüllt die Eintragungswerberin/der Eintragungswerber die für die Art der Berufsausübung
  vorgeschriebenen Erfordernisse nicht, so hat die Präsidentin/der Präsident der Österreichischen Ärztekammer dies mit
  Bescheid festzustellen.“
* **§ 29 Abs 1** (Auszug): „Der Österreichischen Ärztekammer sind vom Arzt binnen einer Woche ferner folgende
  schriftliche Meldungen zu erstatten“. Z 2: „eine zeitlich befristete Verlegung jedoch nur dann, wenn sie
  voraussichtlich drei Monate übersteigt“. Z 4: „jeder Verzicht auf die Berufsausübung sowie die Einstellung der
  ärztlichen Tätigkeit für länger als drei Monate“.

## Rechtsprechung

* **OGH RS0111591** (10ObS340/98t, `ECLI:AT:OGH0002:1999:RS0111591`): »Bei der Eintragung in die Ärzteliste handelt es
  sich um einen konstitutiven Rechtsakt.« Siehe `AerzteG.Berufsberechtigung`.
* **OGH RS0130870** (6Ob48/16a, `ECLI:AT:OGH0002:2016:RS0130870`): zu Daten in öffentlichen Registern; betrifft
  Datenschutz, nicht die Frage, welche Daten der Ärzteliste öffentlich sind.

## Spannungen

### Approbierte Ärztinnen und Ärzte in § 27 Abs 2

**Art:** Wortlaut. **Wortlaut:** § 27 Abs 2 Satz 1 nennt „Arzt für Allgemeinmedizin, Facharzt, Arzt mit partiellem
Berufszugang (§ 5a Abs. 1a) oder Turnusarzt“, nicht die approbierte Ärztin; § 4 Abs 1 verlangt die Eintragung auch von
ihr. **Modell:** Auch sie muss sich vor der Tätigkeit anmelden (`anmeldungVorTaetigkeit`), weil ohne Anmeldung keine
Eintragung zustande kommt.

### Klammerzusätze bei den öffentlichen Daten

**Art:** Wortlaut. **Wortlaut:** § 27 Abs 1 nennt „15 (§§ 62 und 138), 16 (§ 56)“. Ob die Klammern den öffentlichen
Teil der Z 15 auf die Untersagungen nach §§ 62 und 138 beschränken oder nur darauf hinweisen, steht nicht da.
**Modell:** Untersagungen nach §§ 62 und 138 sind öffentlich, die übrigen Hinweise der Z 15 offen; Z 16 ist öffentlich.

## Annahmen

* „Binnen einer Woche“ endet am siebten Tag nach dem Ereignis; fällt er auf einen freien Tag, ist der folgende
  Werktag offen (`Grundlagen.Fristende`). Eine Meldung vor dem Ereignis ist offen.
* „Nicht älter als drei Monate“ rechnet `Berufsberechtigung.nachweisFrisch`; eine Anmeldung vor der Ausstellung ist
  unmöglich und daher offen.

## Nicht modelliert

Verordnungsermächtigungen, Datenzugriffsrechte der Länder und des Bundes im Einzelnen und die Einrichtung der Liste.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p23: aufgehoben durch BGBl. I Nr. 156/2005`
* `@nicht-modelliert 10011138/p24: Verordnungsermächtigungen des Ministers und der Ärztekammer zur Ausbildung`
* `@nicht-modelliert 10011138/p25: Ermächtigung der Ärztekammer zu einem Lehr- und Lernzielkatalog`
* `@nicht-modelliert 10011138/p26/abs3: Verordnungsermächtigung zur Form der Zeugnisse und Ausbildungsbücher`
* `@nicht-modelliert 10011138/p27/abs2/satz3: Verweis auf das Anerkennungsverfahren, gerechnet in AerzteG.Anerkennungsverfahren`
* `@nicht-modelliert 10011138/p27/abs6: Ermessen der Ärztekammer, eine ausländische Stelle zu befragen; die Hemmung rechnet AerzteG.Anerkennungsverfahren`
* `@nicht-modelliert 10011138/p27/abs12: Mitteilung der Eintragung an Behörden`
* `@nicht-modelliert 10011138/p27a/abs1/satz1: Bereitstellung der Daten an Länder und Landesgesundheitsfonds über Schnittstellen`
* `@nicht-modelliert 10011138/p27a/abs1/z1-3: Empfänger und Zwecke der Datenbereitstellung`
* `@nicht-modelliert 10011138/p27a/abs1/s1/satz1: Bereitstellungspflicht der Ärztekammer`
* `@nicht-modelliert 10011138/p27a/abs2: Katalog der zugänglichen Daten`
* `@nicht-modelliert 10011138/p27a/abs3: Daten aus der Ausbildungsstellenverwaltung`
* `@nicht-modelliert 10011138/p27a/abs4/satz1-3: Verarbeitungsermächtigung und datenschutzrechtliche Verantwortung`
* `@nicht-modelliert 10011138/p27a/abs5: Grundsatzbestimmung für die Landesgesetzgebung`
* `@nicht-modelliert 10011138/p27b/abs1: Bereitstellung der Daten an den Gesundheitsminister`
* `@nicht-modelliert 10011138/p27b/abs2: Katalog der bereitzustellenden Daten`
* `@nicht-modelliert 10011138/p27b/abs3-5: Ausbildungsstellendaten, Verarbeitungsermächtigung, Verantwortung`
* `@nicht-modelliert 10011138/p29/abs2: Mitteilung der Änderungen an Behörden`
* `@nicht-modelliert 10011138/p29/abs3: Verordnungsermächtigung zur Ärzteliste`
* `@nicht-modelliert 10011138/p30/abs1: Auskünfte im Binnenmarkt-Informationssystem an ausländische Behörden`
* `@nicht-modelliert 10011138/p30/abs2/satz2-4: Fristbeginn bei eigener Entscheidung, Unterrichtung und Überprüfung der Meldung`
* `@nicht-modelliert 10011138/p30/abs3: Inhalt der Meldung`
* `@nicht-modelliert 10011138/p30/abs5: Ermessen bei Auskünften über anhängige Verfahren`
* `@nicht-modelliert 10011138/p30/abs6: Amtshilfe und Zusammenarbeit der Behörden`
-/

-- Modultabelle: §§ 26 bis 30 ÄrzteG (Rasterzeugnis, Ärzteliste, Anmeldung, Nachweise, Eintragung, Wochenmeldungen) | `aerzteg_zeugnis_drei_monate`, `aerzteg_meldung_binnen_woche`, `aerzteg_versagung_mit_bescheid`, `aerzteg_befristete_verlegung_ab_drei_monaten`

namespace AustrianLawLean.AerzteG.Aerzteliste

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Rasterzeugnis (§ 26) -/

/-- @key 10011138/p26/abs1
    § 26 Abs 1: Die Basisausbildung wird durch Rasterzeugnisse nachgewiesen, die Ausbildung zur Fachärztin durch
    Rasterzeugnisse und ein Prüfungszertifikat. -/
def ausbildungNachgewiesen (facharztausbildung rasterzeugnis pruefungszertifikat : Bool) : Bool :=
  rasterzeugnis && (!facharztausbildung || pruefungszertifikat)

/-- @key 10011138/p26/abs2
    § 26 Abs 2: Das Rasterzeugnis ist von den ausbildenden Ärzten zu unterfertigen und stellt fest, ob das Fach mit
    oder ohne Erfolg zurückgelegt worden ist. -/
def rasterzeugnisFormgerecht (unterfertigt erfolgsfeststellung : Bool) : Bool :=
  unterfertigt && erfolgsfeststellung

/-! ## Öffentliche Daten (§ 27 Abs 1) -/

/-- Ein Datum der Ärzteliste nach § 27 Abs 1 Z 1 bis 18. Die Z 15 ist geteilt nach der Klammer „§§ 62 und 138“. -/
inductive Listendatum where
  /-- Z 1: Eintragungsnummer. -/
  | eintragungsnummer
  /-- Z 2: Vor- und Zuname, Geburtsname. -/
  | name
  /-- Z 3: Datum und Ort der Geburt. -/
  | geburtsdatum
  /-- Z 4: Staatsangehörigkeit. -/
  | staatsangehoerigkeit
  /-- Z 5: akademische Grade. -/
  | akademischeGrade
  /-- Z 6: Hauptwohnsitz. -/
  | hauptwohnsitz
  /-- Z 7: Zustelladresse. -/
  | zustelladresse
  /-- Z 8: Berufssitze und Dienstorte. -/
  | berufssitzeUndDienstorte
  /-- Z 9: Wohnsitz oder Ort und Art der Tätigkeit (§ 47). -/
  | wohnsitzarztTaetigkeit
  /-- Z 10: Berufsbezeichnungen und Titel. -/
  | berufsbezeichnungen
  /-- Z 11: Diplome der Ärztekammer. -/
  | diplome
  /-- Z 12: Ausbildungsbezeichnungen. -/
  | ausbildungsbezeichnungen
  /-- Z 12a: Hinweis auf partiellen Berufszugang. -/
  | partiellerBerufszugang
  /-- Z 13: Verträge mit Sozialversicherungsträgern und Krankenfürsorgeanstalten. -/
  | kassenvertraege
  /-- Z 14: Tätigkeiten nach § 45 Abs 3. -/
  | weitereTaetigkeiten45
  /-- Z 15: Untersagung nach § 62 oder § 138. -/
  | untersagung62oder138
  /-- Z 15: die übrigen Hinweise (Einstellung, Verzicht, Wiederaufnahme, Erlöschen, andere Untersagung). -/
  | uebrigeBerufsausuebungsHinweise
  /-- Z 16: Ordinationen und Gemeinschaften. -/
  | ordinationen
  /-- Z 17: Gruppenpraxen. -/
  | gruppenpraxen
  /-- Z 18: Bewilligung zur Hausapotheke. -/
  | hausapotheke
  deriving DecidableEq, Repr

/-- @key 10011138/p27/abs1/satz1, 10011138/p27/abs1/satz2
    § 27 Abs 1: Welche Daten öffentlich sind (Z 1, 2, 5, 7 bis 13, 15, 16, 18). Geburtsdaten, Staatsangehörigkeit,
    Hauptwohnsitz, die Z 14 und die Z 17 stehen nicht in der Aufzählung; sie sind nach dieser Bestimmung nicht
    öffentlich. -/
def oeffentlich : Listendatum → Wertung
  | .eintragungsnummer | .name | .akademischeGrade | .zustelladresse | .berufssitzeUndDienstorte
  | .wohnsitzarztTaetigkeit | .berufsbezeichnungen | .diplome | .ausbildungsbezeichnungen
  | .partiellerBerufszugang | .kassenvertraege | .untersagung62oder138 | .ordinationen | .hausapotheke => .ja
  | .uebrigeBerufsausuebungsHinweise => .offen
  | .geburtsdatum | .staatsangehoerigkeit | .hauptwohnsitz | .weitereTaetigkeiten45 | .gruppenpraxen => .nein

/-- @key 10011138/p27/abs1/z1-18, 10011138/p27/abs1/z12a
    @key 10011138/p27/abs13
    § 27 Abs 13: Die Dienstgeber geben mit den Meldungen zur Sozialversicherung die Daten der Z 2 bis 6, 8 und 10
    bekannt. -/
def vomDienstgeberZuMelden : Listendatum → Bool
  | .name | .geburtsdatum | .staatsangehoerigkeit | .akademischeGrade | .hauptwohnsitz
  | .berufssitzeUndDienstorte | .berufsbezeichnungen => true
  | _ => false

/-! ## Anmeldung und Nachweise (§ 27 Abs 2 bis 5) -/

/-- @key 10011138/p27/abs2/satz1
    § 27 Abs 2 Satz 1: Die Anmeldung zur Eintragung ist vor Aufnahme der ärztlichen Tätigkeit vorzunehmen (auch von
    Approbierten, siehe Spannungen). Für die dislozierte Führung von Abteilungen gilt § 36a (vier Wochen ab Beginn). -/
def anmeldungRechtzeitig (anmeldung aufnahme : Datum) : Bool :=
  Datum.le anmeldung aufnahme

/-- Die Form der Unterlagen und der Anmeldung. -/
structure Unterlagenform where
  /-- Original oder beglaubigte Abschrift. -/
  originalOderBeglaubigt : Bool
  /-- Es sind fremdsprachige Urkunden dabei. -/
  fremdsprachig : Bool
  /-- Eine Übersetzung ist im Einzelfall erforderlich. -/
  uebersetzungErforderlich : Bool
  /-- Die beglaubigte Übersetzung liegt bei. -/
  beglaubigteUebersetzung : Bool
  /-- Die Anmeldung ist in deutscher Sprache eingebracht. -/
  inDeutsch : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p27/abs2/satz4, 10011138/p27/abs2/satz5
    § 27 Abs 2 Satz 4 und 5: Original oder beglaubigte Abschrift, erforderlichenfalls beglaubigte Übersetzung, Anmeldung
    in deutscher Sprache. -/
def unterlagenInDerForm (f : Unterlagenform) : Bool :=
  f.originalOderBeglaubigt && (!(f.fremdsprachig && f.uebersetzungErforderlich) || f.beglaubigteUebersetzung) && f.inDeutsch

/-- @key 10011138/p27/abs2/satz2
    § 27 Abs 2 Satz 2: Auf Verlangen und soweit erforderlich sind die Bescheinigungen des Herkunftsstaates (Entsprechung
    mit der Richtlinie 2005/36/EG und keine Untersagung) vorzulegen. -/
def herkunftsbescheinigungenVorzulegen (verlangt erforderlich : Bool) : Bool :=
  verlangt && erforderlich

/-- @key 10011138/p27/abs2/satz6
    § 27 Abs 2 Satz 6: Vor Aufnahme einer unselbständigen Tätigkeit weist der Dienstgeber auf die Anmeldepflicht hin. -/
def dienstgeberHinweispflicht (unselbstaendig bereitsEingetragen : Bool) : Bool :=
  unselbstaendig && !bereitsEingetragen

/-- @key 10011138/p27/abs3/satz1, 10011138/p27/abs3/satz2
    § 27 Abs 3: Wer im Dienstverhältnis arbeiten will und unter das AuslBG fällt, weist zusätzlich die
    ausländerbeschäftigungsrechtlichen Voraussetzungen nach; sie gelten als Berufsvoraussetzungen. -/
def auslbgErfuellt (dienstverhaeltnisAngestrebt unterAuslbg voraussetzungenNachgewiesen : Bool) : Bool :=
  !(dienstverhaeltnisAngestrebt && unterAuslbg) || voraussetzungenNachgewiesen

/-- @key 10011138/p27/abs4/satz1, 10011138/p27/abs4/satz2
    § 27 Abs 4 Satz 2 und Abs 5 Satz 3: Zeugnis oder Bescheinigung sind zum Zeitpunkt der Anmeldung höchstens drei
    Monate alt. Eine Anmeldung vor der Ausstellung ist offen. -/
def nachweisGueltig (ausgestellt anmeldung : Datum) : Wertung :=
  if Datum.lt anmeldung ausgestellt then .offen
  else Wertung.ofBool (Berufsberechtigung.nachweisFrisch ausgestellt anmeldung)

/-- @key 10011138/p27/abs4/satz1
    § 27 Abs 4 Satz 1: Das ärztliche Zeugnis weist die gesundheitliche Eignung nach, wenn daraus hervorgeht, dass keine
    Beeinträchtigungen die Erfüllung der Berufspflichten in Frage stellen, und es frisch genug ist. -/
def gesundheitNachgewiesen (zeugnisOhneBeeintraechtigung : Bool) (ausgestellt anmeldung : Datum) : Wertung :=
  (Wertung.ofBool zeugnisOhneBeeintraechtigung).und (nachweisGueltig ausgestellt anmeldung)

/-- @key 10011138/p27/abs5/satz1, 10011138/p27/abs5/z1, 10011138/p27/abs5/z2, 10011138/p27/abs5/s1
    § 27 Abs 5: Strafregisterbescheinigung, dazu eine Disziplinarstrafregisterbescheinigung, wo das Recht des
    Herkunftsstaates sie vorsieht; keine Verurteilung darin, die eine verlässliche Berufsausübung nicht erwarten lässt
    (Wertung); nicht älter als drei Monate. -/
def vertrauenNachgewiesen (strafregister disziplinarVorgesehen disziplinarVorgelegt : Bool)
    (schaedlicheVerurteilung : Wertung) (ausgestellt anmeldung : Datum) : Wertung :=
  (Wertung.ofBool (strafregister && (!disziplinarVorgesehen || disziplinarVorgelegt))).und
    (schaedlicheVerurteilung.nicht.und (nachweisGueltig ausgestellt anmeldung))

/-! ## Eintragung oder Versagung (§ 27 Abs 9 und 10) -/

/-- Was die Ärztekammer zu tun hat. -/
inductive Erledigung where
  /-- Eintragung in die Ärzteliste und Ausweis; `bis` ist die Befristung. -/
  | eintragen (bis : Option Datum)
  /-- Feststellungsbescheid, dass die Erfordernisse fehlen. -/
  | versagungsbescheid
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- @key 10011138/p27/abs9/satz1, 10011138/p27/abs9/satz2, 10011138/p27/abs10
    § 27 Abs 9 und 10: Sind die Erfordernisse erfüllt, ist einzutragen, bei befristeter Beschäftigungsbewilligung
    befristet; sonst stellt die Präsidentin oder der Präsident das Fehlen mit Bescheid fest. -/
def erledigung (erfordernisseErfuellt : Wertung) (auslaenderrechtBis : Option Datum) : Erledigung :=
  match erfordernisseErfuellt with
  | .ja => .eintragen auslaenderrechtBis
  | .nein => .versagungsbescheid
  | .offen => .offen

/-- @key 10011138/p27/abs9/satz3, 10011138/p27/abs9/satz4
    § 27 Abs 9 Satz 3 und 4: Bei befristeter Eintragung wird das Erlöschen nach Fristablauf schriftlich mitgeteilt; ein
    Feststellungsbescheid nach § 59 Abs 3 kann dann unterbleiben. -/
def erloeschenshinweisMitzuteilen : Erledigung → Bool
  | .eintragen (some _) => true
  | _ => false

/-- @key 10011138/p27/abs9/satz5
    § 27 Abs 9 Satz 5: Beim partiellen Berufszugang ist erforderlichenfalls eine deutschsprachige Bezeichnung
    bescheidmäßig festzulegen. -/
def deutscheBezeichnungFestzulegen (partiellerZugang erforderlich : Bool) : Bool :=
  partiellerZugang && erforderlich

/-! ## Datenzugriff und Löschung (§§ 27a, 27b) -/

/-- @key 10011138/p27a/abs1/s1/satz2
    § 27a Abs 1: Daten über eine Ärztin bekommen nur die Länder und Fonds, in deren Land sie Berufssitz oder Dienstort
    hat. -/
def datenAnLandZulaessig (berufssitzImLand dienstortImLand : Bool) : Bool :=
  berufssitzImLand || dienstortImLand

/-- @key 10011138/p27a/abs4/satz4, 10011138/p27b/abs6
    § 27a Abs 4 und § 27b Abs 6: Die Daten sind zu löschen, sobald sie nicht mehr erforderlich sind, spätestens nach
    der Streichung aus der Ärzteliste. -/
def datenZuLoeschen (nichtMehrErforderlich ausListeGestrichen : Bool) : Bool :=
  nichtMehrErforderlich || ausListeGestrichen

/-! ## Meldungen binnen einer Woche (§ 29 Abs 1) -/

/-- Ein Ereignis, das eine Meldung an die Ärztekammer auslösen kann. -/
inductive Ereignis where
  /-- Z 1: Namensänderung. -/
  | namensaenderung
  /-- Z 2: Eröffnung, Auflassung oder dauernde Verlegung eines Berufssitzes oder Dienstortes. -/
  | berufssitz
  /-- Z 2: befristete Verlegung; `monateUeber3` sagt, ob sie voraussichtlich mehr als drei Monate dauert. -/
  | befristeteVerlegung (monateUeber3 : Bool)
  /-- Z 3: Wechsel des Wohnsitzes oder gewöhnlichen Aufenthalts. -/
  | wohnsitzwechsel
  /-- Z 4: Verzicht auf die Berufsausübung. -/
  | verzicht
  /-- Z 4: Einstellung der Tätigkeit; `laengerAls3Monate`. -/
  | einstellung (laengerAls3Monate : Bool)
  /-- Z 5: Aufnahme oder Ende einer Tätigkeit außerhalb des ersten Berufssitzes (§ 45 Abs 3). -/
  | taetigkeitAusserhalbBerufssitz
  /-- Z 6: Aufnahme oder Ende einer Nebentätigkeit. -/
  | nebentaetigkeit
  /-- Z 7: Gemeinschaft oder Gruppenpraxis, Beteiligung. -/
  | gemeinschaftOderGruppenpraxis
  /-- Z 8: Wiederaufnahme nach § 59 Abs 5. -/
  | wiederaufnahme
  /-- Z 9: Tätigkeit nach § 59 Abs 7 (Hauptwohnsitz melden). -/
  | angehoerigenbehandlung
  deriving DecidableEq, Repr

/-- @key 10011138/p29/abs1/z1-9
    § 29 Abs 1: Welche Ereignisse meldepflichtig sind. Eine befristete Verlegung und eine Einstellung sind es nur, wenn
    sie mehr als drei Monate dauern. -/
def meldepflichtig : Ereignis → Bool
  | .befristeteVerlegung u => u
  | .einstellung l => l
  | _ => true

/-- @key 10011138/p29/abs1/satz1
    § 29 Abs 1: Die Meldung ist schriftlich binnen einer Woche zu erstatten. Vor dem Ereignis offen. -/
def meldungRechtzeitig (ereignisTag meldung : Datum) : Wertung :=
  if Datum.lt meldung ereignisTag then .offen
  else rechtzeitigMitOderOhneVerschiebung (ereignisTag.plusTage 7) meldung

/-! ## Binnenmarkt-Meldungen und Bescheinigungen (§ 30) -/

/-- Worüber die Ärztekammer andere Staaten informiert. -/
inductive Massnahme where
  /-- Erlöschen oder Ruhen nach § 59 Abs 1 Z 1, 2, 4 oder 5. -/
  | erloeschen1245
  /-- Erlöschen nach § 59 Abs 1 Z 3 oder 6 (Einstellung, Verzicht). -/
  | erloeschen36
  /-- Befristete Untersagung nach § 61. -/
  | untersagung61
  /-- Vorläufige Untersagung nach § 62. -/
  | untersagung62
  deriving DecidableEq, Repr

/-- @key 10011138/p30/abs2/satz1
    § 30 Abs 2 Satz 1: Gemeldet wird binnen drei Tagen das Erlöschen nach § 59 Abs 1 Z 1, 2, 4 und 5 und die
    Untersagung nach §§ 61 und 62; Einstellung und Verzicht nicht. -/
def imiMeldepflicht : Massnahme → Bool
  | .erloeschen1245 | .untersagung61 | .untersagung62 => true
  | .erloeschen36 => false

/-- @key 10011138/p30/abs4
    § 30 Abs 4: Wer eingetragen ist, bekommt auf Antrag eine Bescheinigung über rechtskräftige Disziplinarstrafen. -/
def disziplinarbescheinigungAuszustellen (eingetragen antrag : Bool) : Bool :=
  eingetragen && antrag

/-! ## Befunde -/

/-- Zeugnis vom 15. September 2026: bei Anmeldung am 15. Dezember frisch, am 16. Dezember nicht; vorher ausgestellt
    geht nicht. -/
theorem aerzteg_zeugnis_drei_monate :
    nachweisGueltig ⟨2026, 9, 15⟩ ⟨2026, 12, 15⟩ = .ja ∧ nachweisGueltig ⟨2026, 9, 15⟩ ⟨2026, 12, 16⟩ = .nein ∧
    nachweisGueltig ⟨2026, 9, 15⟩ ⟨2026, 9, 15⟩ = .ja ∧ nachweisGueltig ⟨2026, 9, 15⟩ ⟨2026, 9, 14⟩ = .offen := by
  decide

/-- Ereignis am Dienstag, 2. März 2027: Die Meldung ist bis 9. März rechtzeitig, am 10. März nicht mehr. -/
theorem aerzteg_meldung_binnen_woche :
    meldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 9⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 10⟩ = .nein ∧
    meldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 15⟩ = .offen ∧ meldungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

/-- Fehlen die Erfordernisse, ergeht ein Bescheid; erfüllt, wird eingetragen, bei befristeter Bewilligung
    befristet. -/
theorem aerzteg_versagung_mit_bescheid (bis : Option Datum) :
    erledigung .nein bis = .versagungsbescheid ∧ erledigung .ja bis = .eintragen bis ∧ erledigung .offen bis = .offen := by
  simp [erledigung]

/-- Eine befristete Verlegung und eine Einstellung sind erst bei mehr als drei Monaten zu melden. -/
theorem aerzteg_befristete_verlegung_ab_drei_monaten :
    meldepflichtig (.befristeteVerlegung false) = false ∧ meldepflichtig (.befristeteVerlegung true) = true ∧
    meldepflichtig (.einstellung false) = false ∧ meldepflichtig (.einstellung true) = true ∧
    meldepflichtig .verzicht = true ∧ meldepflichtig .berufssitz = true := by
  decide

example :
    ausbildungNachgewiesen false true false = true ∧ ausbildungNachgewiesen true true false = false ∧
    ausbildungNachgewiesen true true true = true ∧ ausbildungNachgewiesen false false true = false ∧
    rasterzeugnisFormgerecht true true = true ∧ rasterzeugnisFormgerecht false true = false ∧
    rasterzeugnisFormgerecht true false = false := by
  decide

example :
    oeffentlich .name = .ja ∧ oeffentlich .zustelladresse = .ja ∧ oeffentlich .partiellerBerufszugang = .ja ∧
    oeffentlich .kassenvertraege = .ja ∧ oeffentlich .untersagung62oder138 = .ja ∧ oeffentlich .hausapotheke = .ja ∧
    oeffentlich .uebrigeBerufsausuebungsHinweise = .offen ∧ oeffentlich .geburtsdatum = .nein ∧
    oeffentlich .hauptwohnsitz = .nein ∧ oeffentlich .gruppenpraxen = .nein ∧ oeffentlich .weitereTaetigkeiten45 = .nein ∧
    vomDienstgeberZuMelden .name = true ∧ vomDienstgeberZuMelden .hauptwohnsitz = true ∧
    vomDienstgeberZuMelden .zustelladresse = false ∧ vomDienstgeberZuMelden .diplome = false := by
  decide

example :
    anmeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ anmeldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = false ∧
    erloeschenshinweisMitzuteilen (.eintragen (some ⟨2027, 3, 1⟩)) = true ∧
    erloeschenshinweisMitzuteilen (.eintragen none) = false ∧ erloeschenshinweisMitzuteilen .versagungsbescheid = false ∧
    unterlagenInDerForm ⟨true, true, true, true, true⟩ = true ∧
    unterlagenInDerForm ⟨true, true, true, false, true⟩ = false ∧
    unterlagenInDerForm ⟨true, true, false, false, true⟩ = true ∧
    unterlagenInDerForm ⟨true, false, true, false, true⟩ = true ∧
    unterlagenInDerForm ⟨false, false, false, false, true⟩ = false ∧
    unterlagenInDerForm ⟨true, false, false, false, false⟩ = false ∧
    herkunftsbescheinigungenVorzulegen true true = true ∧ herkunftsbescheinigungenVorzulegen true false = false ∧
    herkunftsbescheinigungenVorzulegen false true = false ∧ dienstgeberHinweispflicht true false = true ∧
    dienstgeberHinweispflicht false false = false ∧ dienstgeberHinweispflicht true true = false ∧
    auslbgErfuellt true true false = false ∧ auslbgErfuellt true true true = true ∧
    auslbgErfuellt true false false = true ∧ auslbgErfuellt false true false = true := by
  decide

example :
    gesundheitNachgewiesen true ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ = .ja ∧
    gesundheitNachgewiesen false ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ = .nein ∧
    gesundheitNachgewiesen true ⟨2026, 9, 15⟩ ⟨2027, 1, 1⟩ = .nein ∧
    vertrauenNachgewiesen true false false .nein ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ = .ja ∧
    vertrauenNachgewiesen true true false .nein ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ = .nein ∧
    vertrauenNachgewiesen true true true .nein ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ = .ja ∧
    vertrauenNachgewiesen false false false .nein ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ = .nein ∧
    vertrauenNachgewiesen true false false .ja ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ = .nein ∧
    vertrauenNachgewiesen true false false .offen ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ = .offen ∧
    deutscheBezeichnungFestzulegen true true = true ∧ deutscheBezeichnungFestzulegen true false = false ∧
    deutscheBezeichnungFestzulegen false true = false ∧
    datenAnLandZulaessig true false = true ∧ datenAnLandZulaessig false false = false ∧
    datenAnLandZulaessig false true = true ∧ datenZuLoeschen true false = true ∧ datenZuLoeschen false true = true ∧
    datenZuLoeschen false false = false ∧
    imiMeldepflicht .erloeschen1245 = true ∧ imiMeldepflicht .erloeschen36 = false ∧
    imiMeldepflicht .untersagung61 = true ∧ imiMeldepflicht .untersagung62 = true ∧
    disziplinarbescheinigungAuszustellen true true = true ∧ disziplinarbescheinigungAuszustellen false true = false ∧
    disziplinarbescheinigungAuszustellen true false = false := by
  decide +kernel

end AustrianLawLean.AerzteG.Aerzteliste
