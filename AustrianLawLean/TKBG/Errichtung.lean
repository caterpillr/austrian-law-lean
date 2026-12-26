import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Errichtung, Räume, Stilllegung, Aufsicht (§§ 12 bis 14, 17, 42, 43, 49)

Wortlaut aus dem RIS (Landesrecht Tirol, Gesetzesnummer 20000439), abgerufen am 26. Dezember 2026, CC BY 4.0.

**Fassung:** § 12 (`LTI40047729`, ab 1. September 2022); § 13 (`LTI40051528`, ab 16. November 2024; davor `LTI40049362`);
§ 14 (`LTI40053188`, ab 1. Dezember 2025; davor `LTI40038801`); § 17 (`LTI40049372`, ab 1. September 2023); § 42
(`LTI40047750`, ab 1. September 2022); § 43 (`LTI40049366`, ab 1. September 2023); § 49 (`LTI40053196`, ab 14. Oktober 2025).

§ 12 Abs 2 lit a: „einen Gruppenraum für jede Kinderbetreuungsgruppe in der unter Bedachtnahme auf die voraussichtliche
Kinderzahl erforderlichen Größe, wobei die Bodenfläche mindestens 2,5 m² für jedes Kind betragen muss“.

§ 12 Abs 6 und 7: „spätestens vier Wochen vor der geplanten Nutzungsänderung anzuzeigen.“ „Die Landesregierung hat die
angezeigte Nutzungsänderung binnen vier Wochen nach dem Vorliegen der vollständigen Anzeige zu prüfen.“ Abs 8: „Erfolgt
innerhalb der im Abs. 7 genannten Frist keine bescheidmäßige Erledigung der Anzeige oder stimmt die Landesregierung
ausdrücklich zu, so gilt die angezeigte Nutzungsänderung als genehmigt.“

§ 13 Abs 3: „Der Erhalter hat der Landesregierung die Errichtung spätestens drei Monate vor der beabsichtigten Aufnahme des
Betriebs schriftlich anzuzeigen.“ Abs 4: „Die Landesregierung hat die Errichtung binnen zwei Monaten nach dem Einlangen der
vollständigen Anzeige zu prüfen. Ergibt sich dabei, dass die Voraussetzungen nach Abs. 1 oder 2 nicht vorliegen, so ist die
Errichtung zu untersagen. Eine Untersagung kommt jedoch nicht in Betracht, wenn die Einhaltung der Voraussetzungen nach
Abs. 2 durch die Vorschreibung entsprechender Bedingungen und/oder Auflagen sichergestellt werden kann.“ Abs 5: „Erfolgt
innerhalb der im Abs. 4 genannten Frist keine bescheidmäßige Erledigung der Anzeige, so gilt die Errichtung der
Kinderbetreuungseinrichtung als genehmigt.“

§ 13 Abs 6: nicht verlässlich ist, wer „a) wegen der Begehung einer strafbaren Handlung, die eine Gefährdung des
Kindeswohles vermuten lässt“, „b) wegen einer vorsätzlichen, mit mehr als einjähriger Freiheitsstrafe bedrohten strafbaren
Handlung oder c) wegen einer strafbaren Handlung gegen fremdes Vermögen von einem Gericht verurteilt worden sind, es sei
denn, dass die Verurteilung getilgt ist oder der Beschränkung über die Erteilung von Auskünften aus dem Strafregister nach
den tilgungsrechtlichen Vorschriften oder vergleichbaren Vorschriften eines anderen Staates unterliegt.“

§ 14 Abs 1: „Er hat die Stilllegung spätestens vier Monate im Voraus der Landesregierung schriftlich mitzuteilen.“ Abs 4 (ab
1. Dezember 2025): Die Wiederaufnahme stillgelegter Gruppen ist „a) drei Monate vor der Wiederaufnahme schriftlich
mitzuteilen, sofern die Wiederaufnahme innerhalb von fünf Jahren nach der Stilllegung erfolgt, oder b) unter sinngemäßer
Anwendung des § 13 Abs. 2 und 3 schriftlich anzuzeigen, sofern die Wiederaufnahme erst nach dem Ablauf von fünf Jahren nach
der Stilllegung erfolgt.“

§ 17 Abs 2: „Das Kinderschutzkonzept ist von der Leitung (§ 30) in Zusammenarbeit mit dem Erhalter und den
Betreuungspersonen mindestens alle zwei Jahre zu evaluieren und gegebenenfalls anzupassen.“

§ 42 Abs 1 und 2: „Stellt die Landesregierung behebbare Mängel fest, so hat sie dem Erhalter die Behebung dieser Mängel
innerhalb einer angemessen festzusetzenden Frist aufzutragen.“ „Wird durch einen solchen Mangel das Kindeswohl erheblich
und unmittelbar gefährdet, so ist zudem der weitere Betrieb der Kinderbetreuungseinrichtung bis zur Behebung dieses Mangels
zu untersagen.“ Abs 3: Die Genehmigung ist zu entziehen, wenn „a) 1. eine der Voraussetzungen für die Errichtung nachträglich
weggefallen ist und 2. der Erhalter seiner Verpflichtung zur Stilllegung nach § 14 Abs. 2 nicht unverzüglich nachgekommen
ist oder b) die Ausübung der Aufsicht durch die Landesregierung wiederholt nicht ermöglicht wurde oder c) der Erhalter einem
Mängelbehebungsauftrag nicht fristgerecht nachkommt und die Mängel so erheblich sind, dass ein gesetzeskonformer Betrieb
der Kinderbetreuungseinrichtung nicht gewährleistet oder das Kindeswohl gefährdet ist oder d) unbehebbare Mängel
festgestellt werden, durch die das Kindeswohl erheblich und unmittelbar gefährdet wird.“

§ 43 Abs 4: „Die Genehmigung nach Abs. 1 erlischt, wenn die Tagesbetreuung mindestens fünf Jahre nicht mehr ausgeübt
wurde.“

§ 49 Abs 18: „Das Kinderschutzkonzept nach § 17 in der Fassung des Gesetzes LGBl. Nr. 58/2023 ist der Landesregierung vom
Erhalter einer Kinderbetreuungseinrichtung, die am 31. August 2023 nach § 13 Abs. 4 oder 5 errichtet ist, bis zum
1. September 2024 vorzulegen.“

## Geltungsbeginn

§§ 12, 42 ab 1. September 2022, § 13 ab 16. November 2024 (davor ein Text mit anderer Fundstelle der Verlässlichkeit, der Rest
gleich), § 14 Abs 4 ab 1. Dezember 2025, §§ 17 und 43 Abs 4 ab 1. September 2023. Die Funktionen mit `Option` geben vorher `none`; die übrigen (Fläche, Prüfung nach § 13 Abs 4, Aufsichtsmaßnahmen, Rückwärtsfristen,
Verlässlichkeit) prüfen keinen Tag und gelten nur für die genannten Zeiträume.

## Rechtsprechung

LVwG Tirol, 1. September 2014, LVwG-2014/32/2243-2 (ECLI:AT:LVWGTI:2014:LVwG.2014.32.2243.2), zur damaligen Fassung des
§ 42, deren Abs 2 und 3 wie heute lauteten: »Eine - wie mit dem gegenständlichen Bescheid angeordnete - unbefristete
Untersagung des Betriebes einer Kinderbetreuungseinrichtungen iSd § 42 Abs 2 TKKG ist im Gesetz nicht vorgesehen.«
Die Untersagung ist eine vorübergehende Maßnahme bis zur Behebung; bei unbehebbaren Mängeln ist die Genehmigung nach Abs 3
lit d zu entziehen. Zur Untersagung nach Abs 2 gehört zuvor der Auftrag nach Abs 1: »Ohne diesen Mängelbehebungsauftrag ist
eine Untersagung des Betriebs nicht zulässig«. Ein Landesverwaltungsgericht, kein Höchstgericht.

LVwG Tirol, 31. Jänner 2023, LVwG-2022/32/1972-11 (ECLI:AT:LVWGTI:2023:LVwG.2022.32.1972.11): Die Entscheidung über die
Errichtungsanzeige fällt weg, wenn die Anzeige zurückgezogen wird; der Versagungsbescheid war ersatzlos zu beheben.

LVwG Tirol, 1. Februar 2023, LVwG-2022/32/2983-4 (ECLI:AT:LVWGTI:2023:LVwG.2022.32.2983.4): Auch bei der Nutzungsänderung nach
§ 12 Abs 6 fällt die Zuständigkeit zur Entscheidung weg, wenn die Anzeige zurückgezogen wird; der Bescheid war ersatzlos zu
beheben.

Abgefragt am 26. Dezember 2026 (RIS, Suchworte ‚Kinderbildungs- und Kinderbetreuungsgesetz‘, Entscheidungstexte von LVwG,
VwGH und VfGH); zu §§ 12, 14, 17 und 43 wurde keine weitere einschlägige Entscheidung ausgewertet.

## Befunde

* Die Untersagung nach § 42 Abs 2 setzt einen behebbaren Mangel voraus; bei unbehebbaren bleibt nur der Entzug
  (`unbehebbar_nie_untersagung`).
* Die Fünfjahresgrenze bei stillgelegten Gruppen unterscheidet Mitteilung und Anzeige (`wiederaufnahme_grenze`).

## Annahmen

Rückwärtsfristen (‚spätestens … vor‘): rechtzeitig bis zum letzten Werktag am oder vor dem rechnerischen Tag, verspätet nach
dem auf § 33 Abs 2 AVG verschobenen Tag, dazwischen `offen` (ob eine Rückwärtsfrist verschoben wird, ordnet der Text nicht an).
Entscheidungsfristen der Landesregierung: Die Fiktion tritt nach dem rechnerischen Ende ein, `offen` zwischen ihm und dem nach
§ 33 Abs 2 AVG verschobenen Tag. ‚Mindestens fünf Jahre‘: am Jahrestag `offen`, danach erloschen.

## Nicht modelliert

* § 21a Abs 3 und 4: Waldkindergartengruppen haben abweichende Räume und Kinderzahlen; `flaecheReicht` und
  `hoechstzahlNachFlaeche` gelten nur für gewöhnliche Gruppenräume.

* § 12 Abs 1, 3 bis 5, 9 (Gestaltung, Planunterlagen, Mitverwendung), Abs 2 lit b bis f (Ausstattung).
* § 13 Abs 1 lit c (Körperschaften), Abs 2 (Voraussetzungen des Betriebs), Abs 3 Satz 2 (Inhalt der Anzeige), Abs 7 (Nachweise;
  für die Frist der Bescheinigung siehe `TKBG.Personal`).
* § 14 Abs 2, 3 (Pflicht zur Stilllegung bei Wegfall), § 15, § 16, § 18 bis § 22e.
* § 42 Abs 4, § 43 Abs 1 bis 3 (Genehmigung der Tagesbetreuung), § 46 (Datenschutz), § 49 Abs 1 bis 2, 4 bis 12, 16, 17, 19,
  20 (Übergang).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 13, 14, 17, 42, 43, 49 TKBG (Tirol): Raumgröße, Nutzungsänderung, Errichtungsanzeige, Verlässlichkeit, Stilllegung, Mängel und Entzug | `hoechstzahlNachFlaeche`, `aufsichtsmassnahmen`, `unbehebbar_nie_untersagung`

namespace AustrianLawLean.TKBG.Errichtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- §§ 12 und 42 ab diesem Tag. -/
def beginn2022 : Datum := ⟨2022, 9, 1⟩
/-- § 13 in der Fassung ab diesem Tag. -/
def beginn2024 : Datum := ⟨2024, 11, 16⟩
/-- § 14 Abs 4 ab diesem Tag. -/
def beginn2025 : Datum := ⟨2025, 12, 1⟩
/-- §§ 17 und 43 ab diesem Tag. -/
def beginn2023 : Datum := ⟨2023, 9, 1⟩

/-! ## Gruppenraum (§ 12 Abs 2 lit a) -/

/-- Wie viele Kinder fasst ein Gruppenraum nach der Mindestfläche von 2,5 m² je Kind? `flaecheDm2`: Bodenfläche in dm²
(2,5 m² = 250 dm²). Die Höchstzahl der Gruppe nach § 10 kommt daneben. -/
def hoechstzahlNachFlaeche (flaecheDm2 : Nat) : Nat := flaecheDm2 / 250

/-- Ist die Mindestfläche je Kind eingehalten? Die erforderliche Größe nach § 12 Abs 2 lit a kann darüber liegen. -/
def flaecheReicht (flaecheDm2 kinder : Nat) : Bool := decide (250 * kinder ≤ flaecheDm2)

/-! ## Fristen -/

/-- Rückwärtsfrist: `tag` ist die Handlung, `rechnerisch` der rechnerisch letzte Tag. -/
def spaetestens (rechnerisch tag : Datum) : Wertung :=
  if rechnerisch.jahr < 2000 || tag.jahr < 2000 then .offen else
  (Ende.aus (vorangehenderTagAvg (argKalender .offen) rechnerisch.toTag) (fristendeAvg33 rechnerisch).toTag).rechtzeitig tag.toTag

/-- § 12 Abs 6: Anzeige der Nutzungsänderung spätestens vier Wochen (28 Tage) vor der geplanten Änderung. -/
def nutzungsaenderungRechtzeitig (aenderung anzeige : Datum) : Wertung :=
  if aenderung.jahr < 2000 then .offen else
  spaetestens (Datum.ofTag (aenderung.toTag - 28)) anzeige

/-- § 13 Abs 3: Anzeige der Errichtung spätestens drei Monate vor Betriebsbeginn. -/
def errichtungsanzeigeRechtzeitig (betriebsbeginn anzeige : Datum) : Wertung :=
  spaetestens (monateZurueck betriebsbeginn 3) anzeige

/-- § 14 Abs 1: Mitteilung der Stilllegung spätestens vier Monate im Voraus. -/
def stilllegungsmitteilungRechtzeitig (stilllegung mitteilung : Datum) : Wertung :=
  spaetestens (monateZurueck stilllegung 4) mitteilung

/-- Stand einer angezeigten Maßnahme mit Genehmigungsfiktion. -/
inductive Stand where
  /-- Innerhalb der Frist bescheidmäßig untersagt. -/
  | untersagt
  /-- Gilt als genehmigt (Fiktion) oder ausdrücklich zugestimmt. -/
  | genehmigt
  /-- Die Frist läuft noch. -/
  | schwebend
  /-- Offen (Verschiebung des Fristendes). -/
  | offen
  deriving DecidableEq, Repr

/-- Fristfiktion: `ende` ist der rechnerisch letzte Tag der Prüffrist, `erledigt` der Tag der Erlassung (Zustellung) eines untersagenden Bescheids. -/
def fiktion (ende : Datum) (erledigt : Option Datum) (heute : Datum) : Stand :=
  if ende.jahr < 2000 || heute.jahr < 2000 then .offen else
  let e := Ende.aus ende.toTag (fristendeAvg33 ende).toTag
  match erledigt with
  | some v =>
    match e.rechtzeitig v.toTag with
    | .ja => .untersagt
    | .nein => .genehmigt
    | .offen => .offen
  | none =>
    if e.spaet < heute.toTag then .genehmigt
    else if heute.toTag ≤ e.frueh then .schwebend
    else .offen

/-- Unmögliche Angaben zu einer Anzeige: Stand vor der vollständigen Anzeige, Untersagung davor oder in der Zukunft, oder
Untersagung und Zustimmung zugleich. -/
def angabenUnmoeglich (vollstaendig : Datum) (untersagung : Option Datum) (zugestimmt : Bool) (heute : Datum) : Bool :=
  Datum.lt heute vollstaendig ||
    untersagung.any (fun u => Datum.lt u vollstaendig || Datum.lt heute u || zugestimmt)

/-- § 12 Abs 7 und 8: vier Wochen nach der vollständigen Anzeige. `zustimmung`: ausdrückliche Zustimmung. `none`: vor dem
1. September 2022 oder bei unmöglichen Angaben (`angabenUnmoeglich`). -/
def nutzungsaenderungStand (vollstaendig : Datum) (untersagung : Option Datum) (zustimmung : Bool) (heute : Datum) :
    Option Stand :=
  if Datum.lt vollstaendig beginn2022 || angabenUnmoeglich vollstaendig untersagung zustimmung heute then none
  else if zustimmung then some .genehmigt
  else some (fiktion (vollstaendig.plusTage 28) untersagung heute)

/-- § 13 Abs 4 und 5: zwei Monate nach Einlangen der vollständigen Anzeige. `genehmigt`: Die Landesregierung hat bescheidmäßig
genehmigt, auch unter Bedingungen oder Auflagen. `none`: vor dem 16. November 2024 oder bei unmöglichen Angaben
(`angabenUnmoeglich`). -/
def errichtungStand (vollstaendig : Datum) (untersagung : Option Datum) (genehmigt : Bool) (heute : Datum) : Option Stand :=
  if Datum.lt vollstaendig beginn2024 || angabenUnmoeglich vollstaendig untersagung genehmigt heute then none
  else if genehmigt then some .genehmigt
  else some (fiktion (vollstaendig.plusMonate 2) untersagung heute)

/-- § 13 Abs 4: Ergebnis der Prüfung, wenn eine Voraussetzung fehlt. -/
inductive Pruefergebnis where
  | keineBeanstandung
  | genehmigtMitAuflagen
  | untersagen
  deriving DecidableEq, Repr

/-- § 13 Abs 4: Fehlt eine Voraussetzung, ist zu untersagen, außer sie lässt sich durch Bedingungen oder Auflagen sichern.
Die Ausnahme nennt nur die Voraussetzungen des Abs 2; fehlt die Berechtigung nach Abs 1, ist zu untersagen. -/
def errichtungPruefung (berechtigt betriebsvoraussetzungen durchAuflagenSicherbar : Bool) : Pruefergebnis :=
  if !berechtigt then .untersagen
  else if betriebsvoraussetzungen then .keineBeanstandung
  else if durchAuflagenSicherbar then .genehmigtMitAuflagen
  else .untersagen

/-! ## Verlässlichkeit (§ 13 Abs 1 und 6) -/

/-- Tatsachen zu einer Verurteilung. -/
structure Verurteilung where
  /-- lit a: Straftat, die eine Gefährdung des Kindeswohls vermuten lässt. -/
  kindeswohl : Bool
  /-- lit b: vorsätzlich. -/
  vorsaetzlich : Bool
  /-- lit b: angedrohte Freiheitsstrafe in Monaten. -/
  strafdrohungMonate : Nat
  /-- lit c: Straftat gegen fremdes Vermögen. -/
  vermoegen : Bool
  /-- getilgt oder der Auskunftsbeschränkung unterliegend. -/
  getilgtOderBeschraenkt : Bool

/-- § 13 Abs 6: Macht die Verurteilung unverlässlich? -/
def schliesstAus (v : Verurteilung) : Bool :=
  !v.getilgtOderBeschraenkt &&
    (v.kindeswohl || (v.vorsaetzlich && decide (12 < v.strafdrohungMonate)) || v.vermoegen)

/-- § 13 Abs 1 lit a: natürliche Person, voll handlungsfähig und verlässlich. -/
def natuerlichePersonBerechtigt (vollHandlungsfaehig : Bool) (verurteilungen : List Verurteilung) : Bool :=
  vollHandlungsfaehig && !verurteilungen.any schliesstAus

/-! ## Wiederaufnahme von Gruppen (§ 14 Abs 4) -/

/-- Wie ist die Wiederaufnahme einer stillgelegten Gruppe zu melden? -/
inductive Wiederaufnahme where
  /-- lit a: Mitteilung drei Monate vorher. -/
  | mitteilung
  /-- lit b: Anzeige nach § 13 Abs 2 und 3. -/
  | anzeige
  deriving DecidableEq, Repr

/-- § 14 Abs 4: innerhalb von fünf Jahren nach der Stilllegung genügt die Mitteilung. `none`: Wiederaufnahme vor dem
1. Dezember 2025 oder vor der Stilllegung. -/
def wiederaufnahmeForm (stilllegung wiederaufnahme : Datum) : Option Wiederaufnahme :=
  if Datum.lt wiederaufnahme beginn2025 || Datum.lt wiederaufnahme stilllegung then none
  else some (if Datum.le wiederaufnahme (stilllegung.plusJahre 5) then .mitteilung else .anzeige)

/-- § 14 Abs 4 lit a: Mitteilung drei Monate vor der Wiederaufnahme. -/
def wiederaufnahmeMitteilungRechtzeitig (wiederaufnahme mitteilung : Datum) : Wertung :=
  spaetestens (monateZurueck wiederaufnahme 3) mitteilung

/-! ## Mängel und Entzug (§ 42 Abs 1 bis 3) -/

/-- Tatsachen und Wertungen zu einem festgestellten Mangel. -/
structure Lage where
  /-- Ein Mangel ist festgestellt; er ist behebbar. -/
  behebbar : Wertung
  /-- Das Kindeswohl ist durch ihn erheblich und unmittelbar gefährdet. -/
  erheblichUnmittelbar : Wertung
  /-- Abs 3 lit a: Errichtungsvoraussetzung weggefallen und Stilllegungspflicht nach § 14 Abs 2 nicht unverzüglich erfüllt. -/
  voraussetzungWeg : Bool
  /-- Abs 3 lit b: Aufsicht wiederholt nicht ermöglicht. -/
  aufsichtWiederholtVereitelt : Bool
  /-- Abs 3 lit c: Mängelbehebungsauftrag nicht fristgerecht erfüllt. -/
  auftragNichtErfuellt : Bool
  /-- Abs 3 lit c: Die Mängel sind so erheblich, dass ein gesetzeskonformer Betrieb nicht gewährleistet oder das Kindeswohl
  gefährdet ist. -/
  soErheblich : Wertung

/-- Die Maßnahmen der Landesregierung. -/
structure Massnahmen where
  /-- Abs 1: Behebungsauftrag mit Frist. -/
  behebungsauftrag : Wertung
  /-- Abs 2: befristete Untersagung des Betriebs bis zur Behebung. -/
  untersagung : Wertung
  /-- Abs 3: Entzug der Genehmigung. -/
  entzug : Wertung
  deriving DecidableEq, Repr

/-- § 42 Abs 1 bis 3. Die Untersagung nach Abs 2 betrifft ‚einen solchen‘, also behebbaren, Mangel; Abs 3 lit d erfasst den
unbehebbaren mit erheblicher und unmittelbarer Gefährdung. Die Untersagung setzt den Auftrag nach Abs 1 voraus (LVwG Tirol,
LVwG-2014/32/2243-2); `untersagung` sagt nur, ob die Voraussetzungen des Mangels vorliegen. -/
def aufsichtsmassnahmen (l : Lage) : Massnahmen where
  behebungsauftrag := l.behebbar
  untersagung := Wertung.und l.behebbar l.erheblichUnmittelbar
  entzug :=
    Wertung.oder (Wertung.ofBool (l.voraussetzungWeg || l.aufsichtWiederholtVereitelt))
      (Wertung.oder (Wertung.und (Wertung.ofBool l.auftragNichtErfuellt) l.soErheblich)
        (Wertung.und (Wertung.nicht l.behebbar) l.erheblichUnmittelbar))

/-! ## Kinderschutzkonzept, Tagesbetreuung -/

/-- § 17 Abs 2: Ist die Evaluierung am Stichtag noch fristgerecht (mindestens alle zwei Jahre seit der letzten)? `none`: vor dem
1. September 2023 oder bei einer Evaluierung nach dem Stichtag. -/
def evaluierungAktuell (letzte stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag beginn2023 || Datum.lt stichtag letzte then none else some (Datum.le stichtag (letzte.plusJahre 2))

/-- § 49 Abs 18: Vorlage des Kinderschutzkonzepts für am 31. August 2023 bestehende Einrichtungen bis 1. September 2024. -/
def konzeptAltbestandRechtzeitig (vorlage : Datum) : Wertung :=
  if vorlage.jahr < 2000 then .offen else
  (Ende.aus (⟨2024, 9, 1⟩ : Datum).toTag (fristendeAvg33 ⟨2024, 9, 1⟩).toTag).rechtzeitig vorlage.toTag

/-- § 43 Abs 4: Ist die Genehmigung der Tagesbetreuung erloschen, wenn zuletzt am `zuletzt` betreut wurde? `none`: vor dem
1. September 2023 oder bei einer letzten Betreuung nach `heute`. -/
def tagesbetreuungErloschen (zuletzt heute : Datum) : Option Wertung :=
  if Datum.lt heute beginn2023 || Datum.lt heute zuletzt then none
  else some <|
    if Datum.lt heute (zuletzt.plusJahre 5) then .nein
    else if heute == zuletzt.plusJahre 5 then .offen
    else .ja

/-! ## Sätze -/

/-- **2,5 m² je Kind:** 50 m² fassen 20 Kinder, 49,9 m² nur 19. -/
theorem flaeche_grenzen :
    hoechstzahlNachFlaeche 5000 = 20 ∧ hoechstzahlNachFlaeche 4999 = 19 ∧ flaecheReicht 5000 20 = true ∧
      flaecheReicht 4999 20 = false := by
  decide

/-- Die Höchstzahl nach der Fläche ist die größte, für die die Fläche reicht. -/
theorem hoechstzahl_scharf (f : Nat) :
    flaecheReicht f (hoechstzahlNachFlaeche f) = true ∧ flaecheReicht f (hoechstzahlNachFlaeche f + 1) = false := by
  unfold flaecheReicht hoechstzahlNachFlaeche
  constructor <;> simp <;> omega

/-- **Errichtungsanzeige:** Betrieb ab 1. Juni 2027 (Dienstag): spätestens 1. März 2027, ein Montag. -/
theorem errichtungsanzeige_grenzen :
    errichtungsanzeigeRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ errichtungsanzeigeRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide

/-- **Rückwärtsfrist am Sonntag:** Vier Wochen vor dem 29. März 2026 ist Sonntag, der 1. März: Freitag, 27. Februar, ist
rechtzeitig, der Sonntag und Montag sind offen, Dienstag verspätet. -/
theorem nutzungsaenderung_sonntag :
    nutzungsaenderungRechtzeitig ⟨2026, 3, 29⟩ ⟨2026, 2, 27⟩ = .ja ∧ nutzungsaenderungRechtzeitig ⟨2026, 3, 29⟩ ⟨2026, 3, 1⟩ = .offen ∧
      nutzungsaenderungRechtzeitig ⟨2026, 3, 29⟩ ⟨2026, 3, 3⟩ = .nein := by
  decide

/-- **Stilllegung:** vier Monate vor dem 1. September 2026 ist Freitag, der 1. Mai (Feiertag): rechtzeitig bis Donnerstag, den
30. April, offen bis Montag, den 4. Mai. -/
theorem stilllegung_feiertag :
    stilllegungsmitteilungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 4, 30⟩ = .ja ∧ stilllegungsmitteilungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 5, 4⟩ = .offen ∧
      stilllegungsmitteilungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide

/-- **Genehmigungsfiktion bei der Nutzungsänderung** (vollständig am 2. März 2026, Ende 30. März, Montag). -/
theorem nutzungsaenderung_fiktion :
    nutzungsaenderungStand ⟨2026, 3, 2⟩ none false ⟨2026, 3, 30⟩ = some .schwebend ∧
      nutzungsaenderungStand ⟨2026, 3, 2⟩ none false ⟨2026, 3, 31⟩ = some .genehmigt ∧
      nutzungsaenderungStand ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) false ⟨2026, 4, 1⟩ = some .untersagt ∧
      nutzungsaenderungStand ⟨2026, 3, 2⟩ (some ⟨2026, 3, 31⟩) false ⟨2026, 4, 1⟩ = some .genehmigt ∧
      nutzungsaenderungStand ⟨2026, 3, 2⟩ none true ⟨2026, 3, 3⟩ = some .genehmigt ∧
      nutzungsaenderungStand ⟨2022, 8, 31⟩ none false ⟨2022, 9, 30⟩ = none ∧
      nutzungsaenderungStand ⟨2026, 3, 2⟩ none false ⟨2026, 3, 1⟩ = none ∧
      nutzungsaenderungStand ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) false ⟨2026, 4, 1⟩ = none ∧
      nutzungsaenderungStand ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) true ⟨2026, 4, 1⟩ = none ∧
      nutzungsaenderungStand ⟨2026, 3, 2⟩ (some ⟨2026, 4, 2⟩) false ⟨2026, 4, 1⟩ = none := by
  decide

/-- **Zwei Monate:** vollständig am 31. Dezember 2025, Ende rechnerisch Samstag, der 28. Februar 2026: bis Montag offen. -/
theorem errichtung_fiktion :
    errichtungStand ⟨2025, 12, 31⟩ none false ⟨2026, 2, 28⟩ = some .schwebend ∧ errichtungStand ⟨2025, 12, 31⟩ none false ⟨2026, 3, 2⟩ = some .offen ∧
      errichtungStand ⟨2025, 12, 31⟩ none false ⟨2026, 3, 3⟩ = some .genehmigt ∧
      errichtungStand ⟨2024, 11, 15⟩ none false ⟨2025, 6, 1⟩ = none ∧
      errichtungStand ⟨2025, 12, 31⟩ none true ⟨2026, 1, 15⟩ = some .genehmigt := by
  decide

/-- Untersagung, Auflagen und die nicht heilbare Berechtigung. -/
theorem tkbg_pruefung_faelle :
    errichtungPruefung true true false = .keineBeanstandung ∧ errichtungPruefung true false true = .genehmigtMitAuflagen ∧
      errichtungPruefung true false false = .untersagen ∧ errichtungPruefung false true true = .untersagen := by
  decide

/-- **Verlässlichkeit:** Ein Jahr Strafdrohung schließt nicht aus, mehr als ein Jahr bei Vorsatz schon; Tilgung hebt auf;
Vermögensdelikte genügen ohne Schwelle. -/
theorem tkbg_verlaesslichkeit_grenzen :
    schliesstAus ⟨false, true, 12, false, false⟩ = false ∧ schliesstAus ⟨false, true, 13, false, false⟩ = true ∧
      schliesstAus ⟨false, false, 120, false, false⟩ = false ∧ schliesstAus ⟨false, false, 1, true, false⟩ = true ∧
      schliesstAus ⟨true, false, 1, false, false⟩ = true ∧ schliesstAus ⟨true, true, 120, true, true⟩ = false ∧
      natuerlichePersonBerechtigt true [⟨false, true, 13, false, true⟩] = true ∧
      natuerlichePersonBerechtigt true [⟨false, true, 13, false, false⟩] = false ∧
      natuerlichePersonBerechtigt false [] = false := by
  decide

/-- **Fünf Jahre** nach der Stilllegung am 1. März 2021: am Jahrestag genügt die Mitteilung, am Tag danach ist anzuzeigen. -/
theorem wiederaufnahme_grenze :
    wiederaufnahmeForm ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ = some .mitteilung ∧ wiederaufnahmeForm ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = some .anzeige ∧
      wiederaufnahmeForm ⟨2021, 3, 1⟩ ⟨2025, 11, 30⟩ = none ∧
      wiederaufnahmeForm ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = none ∧
      wiederaufnahmeMitteilungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 2, 27⟩ = .ja ∧
      wiederaufnahmeMitteilungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 3, 3⟩ = .nein := by
  decide

/-- **Unbehebbar heißt nie Untersagung** (§ 42 Abs 2): Für jeden unbehebbaren Mangel ist die Untersagung nach Abs 2 nein und
kein Behebungsauftrag zu erteilen. -/
theorem unbehebbar_nie_untersagung (l : Lage) (h : l.behebbar = .nein) :
    (aufsichtsmassnahmen l).untersagung = .nein ∧ (aufsichtsmassnahmen l).behebungsauftrag = .nein := by
  simp [aufsichtsmassnahmen, h, Wertung.und]

/-- **Unbehebbar und gefährlich heißt Entzug** (§ 42 Abs 3 lit d), ganz gleich, was sonst vorliegt. -/
theorem unbehebbar_gefaehrlich_entzug (l : Lage) (h : l.behebbar = .nein) (g : l.erheblichUnmittelbar = .ja) :
    (aufsichtsmassnahmen l).entzug = .ja := by
  obtain ⟨b, e, v, a, n, s⟩ := l
  simp only at h g
  subst h g
  cases v <;> cases a <;> cases n <;> cases s <;> rfl

/-- Die Fälle des § 42: behebbarer gefährlicher Mangel (Auftrag und Untersagung, kein Entzug), verfehlter Auftrag mit
erheblichen Mängeln (Entzug), offene Behebbarkeit. -/
theorem tkbg_massnahmen_faelle :
    aufsichtsmassnahmen ⟨.ja, .ja, false, false, false, .nein⟩ = ⟨.ja, .ja, .nein⟩ ∧
      aufsichtsmassnahmen ⟨.ja, .nein, false, false, true, .ja⟩ = ⟨.ja, .nein, .ja⟩ ∧
      aufsichtsmassnahmen ⟨.ja, .nein, false, false, true, .nein⟩ = ⟨.ja, .nein, .nein⟩ ∧
      aufsichtsmassnahmen ⟨.offen, .ja, false, false, false, .nein⟩ = ⟨.offen, .offen, .offen⟩ ∧
      (aufsichtsmassnahmen ⟨.ja, .nein, true, false, false, .nein⟩).entzug = .ja ∧
      (aufsichtsmassnahmen ⟨.ja, .nein, false, true, false, .nein⟩).entzug = .ja := by
  decide

/-- Evaluierung alle zwei Jahre; Konzept der Altbestände bis 1. September 2024 (Sonntag: bis Montag offen). -/
theorem tkbg_kinderschutz_grenzen :
    evaluierungAktuell ⟨2024, 1, 10⟩ ⟨2026, 1, 10⟩ = some true ∧ evaluierungAktuell ⟨2024, 1, 10⟩ ⟨2026, 1, 11⟩ = some false ∧
      evaluierungAktuell ⟨2021, 1, 10⟩ ⟨2023, 8, 31⟩ = none ∧ evaluierungAktuell ⟨2026, 1, 11⟩ ⟨2026, 1, 10⟩ = none ∧ konzeptAltbestandRechtzeitig ⟨2024, 9, 1⟩ = .ja ∧
      konzeptAltbestandRechtzeitig ⟨2024, 9, 2⟩ = .offen ∧ konzeptAltbestandRechtzeitig ⟨2024, 9, 3⟩ = .nein := by
  decide

/-- **Fünf Jahre ohne Tagesbetreuung:** am Jahrestag offen, danach erloschen. -/
theorem tkbg_tagesbetreuung_grenze :
    tagesbetreuungErloschen ⟨2021, 6, 30⟩ ⟨2026, 6, 29⟩ = some .nein ∧ tagesbetreuungErloschen ⟨2021, 6, 30⟩ ⟨2026, 6, 30⟩ = some .offen ∧
      tagesbetreuungErloschen ⟨2021, 6, 30⟩ ⟨2026, 7, 1⟩ = some .ja ∧
      tagesbetreuungErloschen ⟨2018, 1, 1⟩ ⟨2023, 8, 31⟩ = none ∧
      tagesbetreuungErloschen ⟨2026, 7, 2⟩ ⟨2026, 7, 1⟩ = none := by
  decide

/-- Untersagung am Tag der vollständigen Anzeige ist möglich; Genehmigung und Untersagung zugleich nicht. -/
example : nutzungsaenderungStand ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) false ⟨2026, 3, 2⟩ = some .untersagt ∧
    errichtungStand ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) false ⟨2026, 6, 1⟩ = some .untersagt ∧
    errichtungStand ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) true ⟨2026, 6, 1⟩ = none := by decide

end AustrianLawLean.TKBG.Errichtung
