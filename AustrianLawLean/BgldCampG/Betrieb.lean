import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Uebergang1980

/-!
# Burgenländisches Camping- und Mobilheimplatzgesetz: Betriebsvorschriften, Campingplatzordnung, Zeltlager und wiederkehrende Prüfung (§§ 13, 14, 18, § 27 Abs 4 bis 7)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 23. Dezember 2026 und künftige Fassung vom 1. Jänner 2027 (LGBl. Nr. 91/2026), CC BY 4.0. Gesetzesnummer `10000156`. Dokumentnummern bis 31. Dezember 2026 / ab 1. Jänner 2027: § 13 `LBG40003963` / `LBG40029892`, § 14 `LBG12002696` / `LBG40029893`, § 18 `LBG40009480` / `LBG40029897`; § 27 `LBG40019965` (beide Fassungen).

Zitate (wörtlich):
* **§ 14 Abs 2, Fassung vom 23. Dezember 2026:** „So sind jedenfalls Bestimmungen über die An- und Abmeldung, über die Höhe des Entgeltes, über die Art und das Ausmaß der Benützung der Einrichtung des Campingplatzes, über die Unterlassung störenden Lärms, über das Verhalten im Brandfalle und über die Dauer der Ruhezeiten zu treffen.“
* **§ 18 Abs 3, Fassung vom 23. Dezember 2026:** „Soll ein Zeltlager im Sinne des Abs. 1 Z 1 oder 2 für mehr als zehn Personen oder für länger als drei Tage errichtet werden, so ist dies spätestens eine Woche vor dessen Errichtung bei der Behörde (Abs. 7) anzumelden.“
* **§ 18 Abs 3, Fassung vom 23. Dezember 2026:** „Die Errichtung eines unvorhergesehenen Zeltlagers für eine Nächtigung bleibt von der Meldepflicht ausgenommen.“
* **§ 27 Abs 4:** „Der Mobilheimplatzbetreiber hat den Mobilheimplatz regelmäßig wiederkehrend alle sechs Jahre prüfen zu lassen, ob dieser dem Genehmigungsbescheid und dem Aufstellplan entspricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Stichtage

§ 13 seit 29. Jänner 2004, § 14 seit 1. März 1983, § 18 seit 28. Juni 1997, § 27 Abs 4 bis 7 seit 17. Juli 2018. Vorher `none`. Die Fassungen ab 2027 (Flüssiggas in der Campingplatzordnung; in § 18 Abs 5 ‚Begleitperson‘ im Sinn des Bgld. JSG 2002 statt ‚Aufsichtsperson‘ im Sinn des früheren Jugendschutzgesetzes) sind eingearbeitet.

## Rechtsprechung

Keine Entscheidung zu diesen Bestimmungen gefunden (Abfragen wie in `BgldCampG.Verfahren`).

## Befunde

* **Ein Jugendlager braucht schon bei elf Personen oder vier Tagen eine Anmeldung (`bgld_zeltlager_anmeldung_grenze`):** Zehn Personen für drei Tage brauchen keine; eine der beiden Grenzen genügt. Ein unvorhergesehenes Lager für eine Nächtigung ist ausgenommen.
* **Die Ordnung muss ab 2027 auch die Flüssiggasverordnung behandeln (`ordnung_2027`):** Eine bis 2026 vollständige Campingplatzordnung wird am 1. Jänner 2027 unvollständig, wenn sie dazu nichts sagt.
* **Alle sechs Jahre Prüfung (`bgld_campg_pruefung_grenze`):** Die nächste Prüfung ist sechs Jahre nach der letzten fällig.

**Annahmen (Lesarten):** (1) „spätestens eine Woche vor“ sind mindestens 7 Tage. (2) Die Fälligkeit nach § 27 Abs 4 wird ab dem Tag der letzten Prüfung gerechnet (der Text sagt nur ‚alle sechs Jahre‘); am Jahrestag selbst ist noch nicht überfällig; fällt er auf einen freien Tag, ist bis zum nächsten Werktag offen. (3) Für Zeltlager öffentlicher Freiluftveranstaltungen (Z 3) gilt nach Abs 6 die Anmeldepflicht des Abs 3 „mit der Maßgabe“; die Schwellen werden als anwendbar gerechnet.

## Geltungsbeginn

Siehe ‚Stichtage‘; die Neuerungen ab 1. Jänner 2027 nach § 32 Abs 5.

## Nicht modelliert

Die Hygiene-, Trinkwasser- und Feuerstellenregeln des § 18 Abs 2 im Einzelnen, die Geschlechtertrennung der Zelte (§ 18 Abs 4), die Untersagung nach § 18 Abs 8, § 14 Abs 1 (Anschlag, Mehrsprachigkeit), § 15 (Überprüfung durch die Behörde).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 14, 18, § 27 Abs 4 bis 7 BgldCampG: Erreichbarkeit, Platzordnung, Zeltlager, Prüfung | `bgld_zeltlager_anmeldung_grenze`, `ordnung_2027`, `bgld_campg_pruefung_grenze`, `maengel_straffrei`

namespace AustrianLawLean.BgldCampG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## Erreichbarkeit (§ 13 Abs 1) -/

/-- § 13 Abs 1: Der Inhaber ist selbst jederzeit erreichbar oder sorgt dafür, dass eine verlässliche verantwortliche Person jederzeit erreichbar ist. -/
def erreichbarkeitErfuellt (stichtag : Datum) (inhaberJederzeitErreichbar verlaesslichePersonJederzeitErreichbar : Bool) :
    Option Bool :=
  if Datum.lt stichtag ⟨2004, 1, 29⟩ then none
  else some (inhaberJederzeitErreichbar || verlaesslichePersonJederzeitErreichbar)

theorem erreichbarkeit_beispiel :
    erreichbarkeitErfuellt ⟨2026, 12, 23⟩ false true = some true ∧
      erreichbarkeitErfuellt ⟨2026, 12, 23⟩ false false = some false := by
  decide

/-! ## Campingplatzordnung (§ 14 Abs 2) -/

/-- Pflichtinhalte der Campingplatzordnung. -/
structure Ordnung where
  anUndAbmeldung : Bool
  entgelt : Bool
  benuetzungDerEinrichtung : Bool
  laerm : Bool
  brandfall : Bool
  fluessiggas : Bool
  ruhezeiten : Bool
  hoechstzahlDerBenuetzer : Bool
  nichtAlsLagerplatzBenuetzbareFlaeche : Bool

/-- § 14 Abs 2: Sind alle Pflichtinhalte vorhanden? Flüssiggas erst ab 1. Jänner 2027. -/
def ordnungVollstaendig (stichtag : Datum) (o : Ordnung) : Option Bool :=
  if Datum.lt stichtag ⟨1983, 3, 1⟩ then none
  else some (o.anUndAbmeldung && o.entgelt && o.benuetzungDerEinrichtung && o.laerm && o.brandfall &&
    (o.fluessiggas || Datum.lt stichtag ⟨2027, 1, 1⟩) && o.ruhezeiten && o.hoechstzahlDerBenuetzer &&
    o.nichtAlsLagerplatzBenuetzbareFlaeche)

/-- Eine Ordnung mit allem außer Flüssiggas. -/
def beispielOrdnung : Ordnung := ⟨true, true, true, true, true, false, true, true, true⟩

theorem ordnung_2027 :
    ordnungVollstaendig ⟨2026, 12, 31⟩ beispielOrdnung = some true ∧
      ordnungVollstaendig ⟨2027, 1, 1⟩ beispielOrdnung = some false ∧
      ordnungVollstaendig ⟨2027, 1, 1⟩ { beispielOrdnung with fluessiggas := true } = some true ∧
      ordnungVollstaendig ⟨2026, 12, 31⟩ { beispielOrdnung with ruhezeiten := false } = some false := by
  decide

/-! ## Zeltlager (§ 18) -/

/-- Art des Zeltlagers (§ 18 Abs 1 Z 1 bis 3). -/
inductive Lagerart where
  | jugendorganisation
  | oeffentlicheJugendbetreuung
  | freiluftveranstaltung
  deriving DecidableEq

/-- Behörde nach § 18 Abs 7. -/
inductive Behoerde where
  | gemeinde
  | bezirksverwaltungsbehoerde
  deriving DecidableEq

/-- § 18 Abs 7: Zuständigkeit. -/
def zustaendig : Lagerart → Behoerde
  | .freiluftveranstaltung => .bezirksverwaltungsbehoerde
  | _ => .gemeinde

/-- § 18 Abs 3 (Z 3 über Abs 6): Ist das Lager anzumelden? -/
def anmeldungNoetig (stichtag : Datum) (personen tage : Nat) (unvorhergesehenEineNaechtigung : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨1997, 6, 28⟩ then none
  else some (!unvorhergesehenEineNaechtigung && (decide (10 < personen) || decide (3 < tage)))

theorem bgld_zeltlager_anmeldung_grenze :
    anmeldungNoetig ⟨2026, 12, 23⟩ 10 3 false = some false ∧
      anmeldungNoetig ⟨2026, 12, 23⟩ 11 3 false = some true ∧
      anmeldungNoetig ⟨2026, 12, 23⟩ 10 4 false = some true ∧
      anmeldungNoetig ⟨2026, 12, 23⟩ 50 1 true = some false ∧
      anmeldungNoetig ⟨1997, 6, 27⟩ 50 10 false = none := by
  decide

/-- § 18 Abs 3: Ist eine Anmeldung am Tag `anmeldung` für eine Errichtung am Tag `errichtung` rechtzeitig (spätestens eine Woche davor)? Fällt der letzte Tag auf einen freien Tag, ist offen, ob eine Anmeldung bis zum nächsten Werktag genügt (Rückwärtsfrist). Vor 2000 rechnet der Kalender `GmbHG.Uebergang1980.kalender1980`; Errichtung vor dem 28. Juni 1997: `offen`. -/
def anmeldungRechtzeitig (anmeldung errichtung : Datum) : Wertung :=
  if Datum.lt errichtung ⟨1997, 6, 28⟩ then .offen
  else if errichtung.jahr < 2000 then
    let letzterTag := AustrianLawLean.GmbHG.Uebergang1980.tag1980 errichtung - 7
    if AustrianLawLean.GmbHG.Uebergang1980.tag1980 anmeldung ≤ letzterTag then .ja
    else if (AustrianLawLean.Grundlagen.Fristende.Regel.art5.ende AustrianLawLean.GmbHG.Uebergang1980.kalender1980 letzterTag).spaet
        < AustrianLawLean.GmbHG.Uebergang1980.tag1980 anmeldung then .nein else .offen
  else
  let letzter := Datum.ofTag (errichtung.toTag - 7)
  if Datum.le anmeldung letzter then .ja
  else if Datum.lt (fristendeAvg33 letzter) anmeldung then .nein else .offen

/-- Errichtung Donnerstag 8. Juli 2027: letzter Tag 1. Juli. Errichtung Samstag 10. Juli: letzter Tag Samstag 3. Juli, der Montag 5. Juli ist offen. -/
theorem anmeldung_frist_grenze :
    anmeldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 8⟩ = .ja ∧
      anmeldungRechtzeitig ⟨2027, 7, 2⟩ ⟨2027, 7, 8⟩ = .nein ∧
      anmeldungRechtzeitig ⟨2027, 7, 5⟩ ⟨2027, 7, 10⟩ = .offen ∧
      anmeldungRechtzeitig ⟨2027, 7, 6⟩ ⟨2027, 7, 10⟩ = .nein ∧
      anmeldungRechtzeitig ⟨1999, 6, 1⟩ ⟨1999, 7, 8⟩ = .ja ∧
      anmeldungRechtzeitig ⟨1999, 7, 1⟩ ⟨1999, 7, 8⟩ = .ja ∧
      anmeldungRechtzeitig ⟨1999, 7, 2⟩ ⟨1999, 7, 8⟩ = .nein ∧
      anmeldungRechtzeitig ⟨1999, 7, 5⟩ ⟨1999, 7, 10⟩ = .offen ∧
      anmeldungRechtzeitig ⟨1999, 7, 6⟩ ⟨1999, 7, 10⟩ = .nein ∧
      anmeldungRechtzeitig ⟨1997, 6, 1⟩ ⟨1997, 6, 27⟩ = .offen ∧
      anmeldungRechtzeitig ⟨1997, 6, 1⟩ ⟨1997, 6, 28⟩ = .ja ∧
      anmeldungRechtzeitig ⟨2000, 7, 1⟩ ⟨2000, 7, 8⟩ = .ja ∧
      anmeldungRechtzeitig ⟨2000, 7, 2⟩ ⟨2000, 7, 8⟩ = .offen ∧
      anmeldungRechtzeitig ⟨2000, 7, 4⟩ ⟨2000, 7, 8⟩ = .nein := by
  decide +kernel

/-- § 18 Abs 5: Bei Teilnehmern unter 18 Jahren (nur Z 1 und 2) muss eine Aufsichts- bzw. Begleitperson anwesend sein. -/
def begleitpersonNoetig (art : Lagerart) (juengsterAlter : Nat) : Bool :=
  art != .freiluftveranstaltung && decide (juengsterAlter < 18)

theorem begleitperson_grenze :
    begleitpersonNoetig .jugendorganisation 17 = true ∧ begleitpersonNoetig .jugendorganisation 18 = false ∧
      begleitpersonNoetig .freiluftveranstaltung 12 = false ∧
      zustaendig .freiluftveranstaltung = .bezirksverwaltungsbehoerde ∧
      zustaendig .oeffentlicheJugendbetreuung = .gemeinde := by
  decide

/-! ## Wiederkehrende Prüfung des Mobilheimplatzes (§ 27 Abs 4 bis 7) -/

/-- § 27 Abs 4: Ist die wiederkehrende Prüfung überfällig? `letzte`: Tag der letzten Prüfung. Endet die sechs Jahre an einem freien Tag,
    ist bis zum nächsten Werktag offen. -/
def pruefungUeberfaellig (stichtag letzte : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 17⟩ then none
  else
    let ende := Datum.plusJahre letzte 6
    some (if Datum.le stichtag ende then .nein else if Datum.lt (fristendeAvg33 ende) stichtag then .ja else .offen)

theorem bgld_campg_pruefung_grenze :
    pruefungUeberfaellig ⟨2027, 3, 1⟩ ⟨2021, 3, 1⟩ = some .nein ∧
      pruefungUeberfaellig ⟨2027, 3, 2⟩ ⟨2021, 3, 1⟩ = some .ja ∧
      pruefungUeberfaellig ⟨2027, 3, 1⟩ ⟨2021, 2, 27⟩ = some .offen ∧
      pruefungUeberfaellig ⟨2027, 3, 2⟩ ⟨2021, 2, 27⟩ = some .ja ∧
      pruefungUeberfaellig ⟨2018, 7, 16⟩ ⟨2012, 1, 1⟩ = none ∧
      pruefungUeberfaellig ⟨2018, 7, 17⟩ ⟨2012, 1, 1⟩ = some .ja := by
  decide +kernel

/-- § 27 Abs 7, ohne Stichtag (`false` sagt nur, dass diese Ausnahme nicht greift): Angezeigte Mängel sind keine Verwaltungsübertretung, wenn die Prüfbescheinigung Behebungsvorschläge mit angemessenen Fristen enthält und die Behebung innerhalb der Frist der Behörde nachgewiesen wird. -/
def mangelBildetKeineUebertretung (angezeigtNachAbs6 vorschlaegeMitFristEnthalten behebungFristgerechtNachgewiesen : Bool) :
    Bool :=
  angezeigtNachAbs6 && vorschlaegeMitFristEnthalten && behebungFristgerechtNachgewiesen

theorem maengel_straffrei :
    mangelBildetKeineUebertretung true true true = true ∧ mangelBildetKeineUebertretung true true false = false ∧
      mangelBildetKeineUebertretung false true true = false ∧
      mangelBildetKeineUebertretung true false true = false := by
  decide

end AustrianLawLean.BgldCampG.Betrieb
