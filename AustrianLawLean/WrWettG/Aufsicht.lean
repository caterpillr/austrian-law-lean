import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Wettengesetz: Beschlagnahme, Schließung, Verfall und Daten (§§ 23, 24 Abs 2, 4 und 6, 26)

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000511): § 23 (`LWI40012681`), § 24
(`LWI40014291`), § 26 (`LWI40013604`). Zum Geltungsbeginn verglichen: § 24 am 7. Jänner 2019 (`LWI40013212`).

Kernzitate (wörtlich):

* **§ 23 Abs 3 Satz 1:** „Besteht der Verdacht, dass die Tätigkeit einer Wettunternehmerin oder eines Wettunternehmers ohne oder
  entgegen der Bewilligung ausgeübt wird, so kann die Behörde ohne vorausgegangenes Verfahren die gänzliche oder teilweise
  Schließung jener Betriebsstätten, die der Durchführung von Sportwetten dienen, verfügen.“
* **§ 23 Abs 6:** „Die Beschwerde an das Verwaltungsgericht gegen einen Bescheid gemäß Abs. 4 hat keine aufschiebende Wirkung.“
* **§ 23 Abs 8:** „so sind diese der Wettunternehmerin oder dem Wettunternehmer dann zum Ersatz mit Bescheid vorzuschreiben, wenn
  sie oder er ihre oder seine Tätigkeit nicht den gesetzlichen Bestimmungen entsprechend ausgeübt hat.“
* **§ 24 Abs 6:** „§ 33a Verwaltungsstrafgesetz 1991 – VStG, BGBl. Nr. 52/1991 in der Fassung BGBl. I Nr. 57/2018, findet auf
  sämtliche Übertretungen nach diesem Gesetz keine Anwendung.“
* **§ 26 Abs 9 Z 4:** „die Aufbewahrung von Protokolldaten für 3 Jahre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 23 in diesem Wortlaut seit dem 7. Juli 2018; § 24 Abs 2, 4 und 6 sind in der am 7. Jänner 2019 geltenden Fassung wortgleich,
ab diesem Tag rechnet das Modell; § 26 gilt seit dem 7. August 2019. Davor geben die Funktionen `none`.

## Rechtsprechung

Abgefragt (nur VwGH): `ris.py judikatur "WettenG Wr §23" --gericht Vwgh` (46 Treffer, 10 gezeigt, Rechtssätze gelesen). Keine
Abfrage zu § 26.

* **Beschlagnahme und Verfall** (Ra 2022/02/0150, 29. 8. 2022, RS L02): § 23 Abs 2 ist Sonderregelung gegenüber § 39 Abs 1 VStG.
* **Kosten** (Ra 2020/02/0057, 1. 4. 2022, ECLI:AT:VWGH:2022:RA2020020057.L01): »Nach § 23 Wr WettenG 2016 sind nicht alle der
  Behörde entstandenen Auslagen zu ersetzen, sondern nur die durch die Betriebsschließung oder Beschlagnahme nach § 23 Abs. 2
  Wr WettenG 2016 oder Maßnahmen gemäß § 23 Abs. 3 legcit. erwachsenen Kosten.« Modell: `kostenersatz`.
* **Parteistellung** (Ra 2021/02/0223, 18. 1. 2022, ECLI:AT:VWGH:2022:RA2021020223.L03): »Der Wettunternehmer, an den mit den
  beschlagnahmten Geräten Wettkunden vermittelt werden, zählt nicht zu den Personen, denen gemäß § 39 VStG Rechtsschutz
  eingeräumt ist.« Modell: `beschwerdeGegenBeschlagnahme`.

## Befunde

* **Schließen und Beschlagnahmen haben verschiedene Voraussetzungen** (§ 23 Abs 2 und 3): Die Beschlagnahme braucht den begründeten
  Verdacht **und** einen offenkundigen Verstoß mit dem Gerät; die Schließung nur den Verdacht. Die Schließung nennt dafür nur die
  Ausübung ohne oder entgegen der „Bewilligung“, nicht entgegen einer Anzeige, die Abs 2 eigens anführt (Wortlautfrage; das Modell
  gibt für den bloßen Verstoß gegen eine Anzeige „nach Abs 3 keine Befugnis“ als `offen`).
* **Keine Beratung statt Strafe** (§ 24 Abs 6, Wortlaut).
* **Die Beschwerde hält die Vollstreckung nicht auf** (§ 23 Abs 6).

## Nicht modelliert

* § 23 Abs 1 (Zutritt, Auskünfte, Probewetten) und Abs 7 (Zwang) als Befugnisse ohne Maß; Abs 4 in `Betrieb.bescheidRechtzeitig`; Abs 9
  (Anzeigepflicht anderer Behörden).
* § 26 Abs 6 und 7 (Übermittlungen an Finanzpolizei, Polizei und Finanzamt), Abs 9 Z 1 bis 3 (organisatorische Vorkehrungen ohne
  Maß), Abs 8 (periodische Überprüfung und Löschung, wenn nicht mehr erforderlich: Wertung).
* § 26a (Anwendung des WiEReG auf Bewilligungsinhaber: Verweis).
* § 24 Abs 2 im Übrigen (Ermessen der Behörde); die Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 24 Abs 2, 4 und 6, 26 Wiener Wettengesetz, VwGH Ra 2020/02/0057 und Ra 2021/02/0223 | `beschlagnahmeMoeglich`, `schliessungMoeglich`

namespace AustrianLawLean.WrWettG.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 23 Abs 2 und 3: Beschlagnahme und Schließung -/

/-- § 23 Abs 2 Satz 1: Kann die Behörde die Beschlagnahme anordnen? Beides: begründeter Verdacht der Ausübung ohne oder entgegen
    einer Bewilligung oder Anzeige, **und** offenkundiger Verstoß mit den Geräten gegen § 24 Abs 1 Z 1 bis 18. `ja` heißt: Befugnis,
    keine Pflicht. `none` vor dem 7. Juli 2018. -/
def beschlagnahmeMoeglich (stichtag : Datum) (begruendeterVerdacht offenkundigerVerstossMitGeraet : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 7⟩ then none
  else some (Wertung.und begruendeterVerdacht offenkundigerVerstossMitGeraet)

/-- Wogegen sich der Verdacht richtet. -/
inductive Verdacht where
  | keiner
  /-- Ausübung ohne oder entgegen der Bewilligung. -/
  | bewilligung
  /-- Ausübung entgegen einer Anzeige, ohne dass die Bewilligung berührt ist. -/
  | nurAnzeige
  deriving DecidableEq, Repr

/-- § 23 Abs 3 Satz 1: Gibt Abs 3 die Befugnis zur Schließung ohne vorausgehendes Verfahren? Der Verstoß nur gegen eine Anzeige ist
    im Wortlaut des Abs 3 nicht genannt (`offen`, Wortlautfrage). Geschlossen werden können nur Betriebsstätten, „die der
    Durchführung von Sportwetten dienen“. `none` vor dem 7. Juli 2018. -/
def schliessungMoeglich (stichtag : Datum) (verdacht : Verdacht) (dientSportwetten : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 7⟩ then none
  else if !dientSportwetten then some .nein
  else some (match verdacht with
    | .keiner => .nein
    | .bewilligung => .ja
    | .nurAnzeige => .offen)

example : beschlagnahmeMoeglich ⟨2026, 3, 1⟩ .ja .ja = some .ja ∧ beschlagnahmeMoeglich ⟨2026, 3, 1⟩ .ja .nein = some .nein ∧
    beschlagnahmeMoeglich ⟨2026, 3, 1⟩ .nein .ja = some .nein ∧ beschlagnahmeMoeglich ⟨2026, 3, 1⟩ .ja .offen = some .offen ∧
    beschlagnahmeMoeglich ⟨2018, 7, 6⟩ .ja .ja = none := by decide

example : schliessungMoeglich ⟨2026, 3, 1⟩ .bewilligung true = some .ja ∧ schliessungMoeglich ⟨2026, 3, 1⟩ .keiner true = some .nein ∧
    schliessungMoeglich ⟨2026, 3, 1⟩ .nurAnzeige true = some .offen ∧ schliessungMoeglich ⟨2017, 1, 1⟩ .bewilligung true = none ∧
    schliessungMoeglich ⟨2026, 3, 1⟩ .bewilligung false = some .nein := by decide

/-- Wie die Bescheinigung nach einer vorläufigen Beschlagnahme zukommt. -/
inductive Bescheinigung where
  | ausstellen
  /-- Eigentümerin oder Eigentümer nicht anwesend: am Aufstellungsort hinterlassen. -/
  | hinterlassen
  deriving DecidableEq, Repr

/-- § 23 Abs 2 Satz 2 und 3: Organe der öffentlichen Aufsicht können vorläufig beschlagnahmen, um sicherzustellen, dass die
    Übertretungen nicht fortgesetzt oder wiederholt werden (`zurVerhinderung`); dann ist die Bescheinigung sofort auszustellen oder
    zu hinterlassen und die Anzeige an die Behörde zu erstatten. Vorausgesetzt ist, dass Übertretungen vorliegen. `none`: keine vorläufige Beschlagnahme oder vor dem 7. Juli 2018. -/
def vorlaeufigeBeschlagnahme (stichtag : Datum) (zurVerhinderung eigentuemerAnwesend : Bool) : Option Bescheinigung :=
  if Datum.lt stichtag ⟨2018, 7, 7⟩ || !zurVerhinderung then none
  else some (if eigentuemerAnwesend then .ausstellen else .hinterlassen)

example : vorlaeufigeBeschlagnahme ⟨2026, 3, 1⟩ true true = some .ausstellen ∧
    vorlaeufigeBeschlagnahme ⟨2026, 3, 1⟩ true false = some .hinterlassen ∧
    vorlaeufigeBeschlagnahme ⟨2026, 3, 1⟩ false true = none ∧ vorlaeufigeBeschlagnahme ⟨2017, 1, 1⟩ true true = none := by decide

/-- § 23 Abs 5: Ist die Schließung auf Antrag unverzüglich zu widerrufen? Nur auf Antrag, wenn zu erwarten ist, dass die Vorschriften,
    deren Nichteinhaltung bestimmend war, künftig eingehalten werden. `ja`: Pflicht. Ohne Antrag sagt Abs 5 nichts (`none`). -/
def widerrufPflicht (stichtag : Datum) (antrag : Bool) (einhaltungZuErwarten : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 7⟩ || !antrag then none else some einhaltungZuErwarten

example : widerrufPflicht ⟨2026, 3, 1⟩ true .ja = some .ja ∧ widerrufPflicht ⟨2026, 3, 1⟩ true .nein = some .nein ∧
    widerrufPflicht ⟨2026, 3, 1⟩ false .ja = none ∧ widerrufPflicht ⟨2017, 1, 1⟩ true .ja = none := by decide

/-- § 23 Abs 6: Hat die Beschwerde gegen einen Bescheid nach Abs 4 aufschiebende Wirkung? Nein. -/
def beschwerdeAufschiebend (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2018, 7, 7⟩ then none else some false

example : beschwerdeAufschiebend ⟨2026, 3, 1⟩ = some false ∧ beschwerdeAufschiebend ⟨2017, 1, 1⟩ = none := by decide

/-- Wer gegen einen Beschlagnahmebescheid Beschwerde erheben will. -/
inductive Person where
  /-- Eigentümerin oder Eigentümer der beschlagnahmten Sachen. -/
  | eigentuemer
  /-- Wettunternehmer, an den mit fremden Geräten Kundschaft vermittelt wird, ohne Eigentümer zu sein. -/
  | wettunternehmerOhneEigentum
  deriving DecidableEq, Repr

/-- § 23 Abs 4 letzter Satz: „unter Nachweis ihrer oder seiner Eigentümerschaft“; für den Wettunternehmer ohne Eigentum: VwGH
    Ra 2021/02/0223 (RS L03). Andere Personen nennt Abs 4 nicht (`none` in der Frage, nicht „nein“). -/
def beschwerdeGegenBeschlagnahme (stichtag : Datum) (person : Person) (eigentumNachgewiesen : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2018, 7, 7⟩ then none
  else some (match person with
    | .eigentuemer => eigentumNachgewiesen
    | .wettunternehmerOhneEigentum => false)

example : beschwerdeGegenBeschlagnahme ⟨2026, 3, 1⟩ .eigentuemer true = some true ∧
    beschwerdeGegenBeschlagnahme ⟨2026, 3, 1⟩ .eigentuemer false = some false ∧
    beschwerdeGegenBeschlagnahme ⟨2026, 3, 1⟩ .wettunternehmerOhneEigentum true = some false ∧
    beschwerdeGegenBeschlagnahme ⟨2018, 1, 1⟩ .eigentuemer true = none := by decide

/-- Woher Kosten der Behörde rühren. -/
inductive Kostenquelle where
  | schliessung
  | beschlagnahme
  /-- Maßnahmen nach Abs 3. -/
  | massnahmeAbs3
  /-- Andere Auslagen (etwa eine Überprüfung ohne Folgen). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 23 Abs 8: Sind die Kosten der Wettunternehmerin vorzuschreiben? Nur bei den drei genannten Quellen (VwGH Ra 2020/02/0057)
    und wenn sie ihre Tätigkeit nicht gesetzmäßig ausgeübt hat. -/
def kostenersatz (stichtag : Datum) (quelle : Kostenquelle) (nichtGesetzmaessigAusgeuebt : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 7⟩ then none
  else some (match quelle with
    | .sonstige => .nein
    | _ => nichtGesetzmaessigAusgeuebt)

example : kostenersatz ⟨2026, 3, 1⟩ .schliessung .ja = some .ja ∧ kostenersatz ⟨2026, 3, 1⟩ .beschlagnahme .nein = some .nein ∧
    kostenersatz ⟨2026, 3, 1⟩ .massnahmeAbs3 .offen = some .offen ∧ kostenersatz ⟨2026, 3, 1⟩ .sonstige .ja = some .nein ∧
    kostenersatz ⟨2018, 1, 1⟩ .schliessung .ja = none := by decide

/-! ## § 24 Abs 2, 4 und 6: Verfall und Strafart -/

/-- § 24 Abs 2: Kann die Behörde die Sachen samt dem darin befindlichen Geld für verfallen erklären? Befugnis, unabhängig von einer
    Bestrafung nach Abs 1, wenn sie entgegen dem Gesetz aufgestellt, betrieben oder verwendet werden. -/
def verfallMoeglich (stichtag : Datum) (entgegenGesetz : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2019, 1, 7⟩ then none else some entgegenGesetz

/-- § 24 Abs 4: Sind verfallene Sachen zu vernichten? Wenn sie nach ihrer Beschaffenheit nur zur Wetttätigkeit taugen und der
    Bescheid rechtskräftig ist. -/
def vernichtungPflicht (stichtag : Datum) (nurZumWetten : Wertung) (rechtskraeftig : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2019, 1, 7⟩ then none else some (Wertung.und (Wertung.ofBool rechtskraeftig) nurZumWetten)

/-- § 24 Abs 6: Gilt § 33a VStG (Beratung statt Strafe) für Übertretungen nach diesem Gesetz? Nein. -/
def beratungStattStrafe (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2019, 1, 7⟩ then none else some false

/-- Ausgewiesen (entfaltet nur die Definition). Befund (ausgewiesen): Ab dem 7. Jänner 2019 gibt es nie Beratung statt Strafe. -/
theorem keine_beratung_statt_strafe (s : Datum) (hs : Datum.lt s ⟨2019, 1, 7⟩ = false) : beratungStattStrafe s = some false := by
  simp [beratungStattStrafe, hs]

example : beratungStattStrafe ⟨2026, 3, 1⟩ = some false := keine_beratung_statt_strafe _ (by decide)

example : verfallMoeglich ⟨2026, 3, 1⟩ .ja = some .ja ∧ verfallMoeglich ⟨2026, 3, 1⟩ .nein = some .nein ∧
    verfallMoeglich ⟨2019, 1, 6⟩ .ja = none ∧ vernichtungPflicht ⟨2026, 3, 1⟩ .ja true = some .ja ∧
    vernichtungPflicht ⟨2026, 3, 1⟩ .ja false = some .nein ∧ vernichtungPflicht ⟨2026, 3, 1⟩ .nein true = some .nein ∧
    beratungStattStrafe ⟨2019, 1, 6⟩ = none := by decide

/-! ## § 26: Datenverarbeitung durch den Magistrat -/

/-- § 26 Abs 1 bis 4: der Zweck der Verarbeitung. -/
inductive Zweck where
  /-- Abs 1: Bewilligung, Anzeigen, Erlöschen, Entziehung, Ruhen. -/
  | bewilligung
  /-- Abs 2: Zuverlässigkeit, Leistungsfähigkeit, Geldwäsche. -/
  | zuverlaessigkeit
  /-- Abs 3: Wettaufsicht und Verwaltungsstrafverfahren. -/
  | aufsicht
  /-- Abs 4: Kundschafts- und Jugendschutz. -/
  | kundenschutz
  deriving DecidableEq, Repr

/-- Die Personengruppen des § 26. -/
inductive Betroffene where
  | antragsteller
  | wettunternehmer
  /-- Geschäftsführung, Vertretung nach außen, verantwortliche Person (bei juristischen Personen und Personengesellschaften). -/
  | leitungspersonen
  | vertragspartner
  | wettkunde
  | terminalEigentuemer
  | betriebsstaettenInhaber
  deriving DecidableEq, Repr

/-- § 26 Abs 1 bis 4: Werden Daten dieser Personengruppe zu diesem Zweck verarbeitet? Die Listen der Absätze. -/
def erfasst : Zweck → Betroffene → Bool
  | .bewilligung, .antragsteller | .bewilligung, .wettunternehmer | .bewilligung, .leitungspersonen
  | .bewilligung, .vertragspartner => true
  | .zuverlaessigkeit, .antragsteller | .zuverlaessigkeit, .wettunternehmer | .zuverlaessigkeit, .leitungspersonen
  | .zuverlaessigkeit, .wettkunde => true
  | .aufsicht, .wettunternehmer | .aufsicht, .leitungspersonen | .aufsicht, .terminalEigentuemer
  | .aufsicht, .betriebsstaettenInhaber | .aufsicht, .wettkunde => true
  | .kundenschutz, .wettunternehmer | .kundenschutz, .leitungspersonen | .kundenschutz, .terminalEigentuemer
  | .kundenschutz, .betriebsstaettenInhaber | .kundenschutz, .wettkunde => true
  | _, _ => false

/-- Die Datenarten, soweit sie zwischen den Absätzen abweichen. -/
inductive Datenart where
  /-- Name, frühere Namen, Geschlecht, Geburt, Kontakt, Staatsangehörigkeit, Melderegisterzahl. -/
  | identitaet
  | verwaltungsstrafen
  | strafgerichtlicheVerurteilungen
  | insolvenzdaten
  | vollmachten
  | firmenbuchUndVereinsregister
  /-- Abs 1 Z 8: Beginn, Dauer und Erlöschen der Bewilligungen. -/
  | bewilligungsdaten
  /-- Abs 1 Z 9: Standorte der Betriebsstätten. -/
  | standortdaten
  deriving DecidableEq, Repr

/-- § 26 Abs 1 bis 4: Nennt der Absatz diese Datenart? Abs 4 kennt weder Strafen noch Vollmachten. -/
def datenartZulaessig : Zweck → Datenart → Bool
  | .bewilligung, _ => true
  | .zuverlaessigkeit, .bewilligungsdaten => false
  | .zuverlaessigkeit, .standortdaten => false
  | .zuverlaessigkeit, _ => true
  | .aufsicht, .insolvenzdaten => false
  | .aufsicht, .bewilligungsdaten => false
  | .aufsicht, .standortdaten => false
  | .aufsicht, _ => true
  | .kundenschutz, .identitaet => true
  | .kundenschutz, .firmenbuchUndVereinsregister => true
  | .kundenschutz, _ => false

/-- § 26 Abs 1 bis 4: Ermächtigt ein Absatz zur Verarbeitung dieser Daten dieser Person? `none` vor dem 7. August 2019.
    `false` heißt: Abs 1 bis 4 ermächtigen nicht; andere Gesetze bleiben unberührt. -/
def verarbeitungErmaechtigt (stichtag : Datum) (zweck : Zweck) (wer : Betroffene) (art : Datenart) : Option Bool :=
  if Datum.lt stichtag ⟨2019, 8, 7⟩ then none else some (erfasst zweck wer && datenartZulaessig zweck art)

/-- Ausgewiesen (entfaltet nur die Definition). Befund: Zum Zweck des Kundschafts- und Jugendschutzes ermächtigt Abs 4 zu keinen Vorstrafen, bei keiner Personengruppe. -/
theorem kunden_ohne_vorstrafen_beim_jugendschutz (s : Datum) (hs : Datum.lt s ⟨2019, 8, 7⟩ = false) (wer : Betroffene) :
    verarbeitungErmaechtigt s .kundenschutz wer .strafgerichtlicheVerurteilungen = some false := by
  simp [verarbeitungErmaechtigt, hs, datenartZulaessig]

example : verarbeitungErmaechtigt ⟨2026, 3, 1⟩ .kundenschutz .wettkunde .strafgerichtlicheVerurteilungen = some false :=
  kunden_ohne_vorstrafen_beim_jugendschutz _ (by decide) _

/-- Beispiele: zur Aufsicht und zur Zuverlässigkeit darf es Vorstrafen einer Wettkundin geben, zur Bewilligung ihre Daten gar
    nicht; Vertragspartner nur bei der Bewilligung; Insolvenzdaten nicht zur Aufsicht. -/
example : verarbeitungErmaechtigt ⟨2026, 3, 1⟩ .aufsicht .wettkunde .strafgerichtlicheVerurteilungen = some true ∧
    verarbeitungErmaechtigt ⟨2026, 3, 1⟩ .zuverlaessigkeit .wettkunde .verwaltungsstrafen = some true ∧
    verarbeitungErmaechtigt ⟨2026, 3, 1⟩ .bewilligung .wettkunde .identitaet = some false ∧
    verarbeitungErmaechtigt ⟨2026, 3, 1⟩ .bewilligung .vertragspartner .identitaet = some true ∧
    verarbeitungErmaechtigt ⟨2026, 3, 1⟩ .aufsicht .vertragspartner .identitaet = some false ∧
    verarbeitungErmaechtigt ⟨2026, 3, 1⟩ .aufsicht .wettunternehmer .insolvenzdaten = some false ∧
    verarbeitungErmaechtigt ⟨2026, 3, 1⟩ .kundenschutz .antragsteller .identitaet = some false ∧
    verarbeitungErmaechtigt ⟨2026, 3, 1⟩ .bewilligung .wettunternehmer .standortdaten = some true ∧
    verarbeitungErmaechtigt ⟨2026, 3, 1⟩ .aufsicht .wettunternehmer .standortdaten = some false ∧
    verarbeitungErmaechtigt ⟨2019, 1, 1⟩ .aufsicht .wettkunde .identitaet = none := by decide

/-- § 26 Abs 5 mit § 19 Abs 5: die Angaben, die der Magistrat bei einer Selbstsperre an die Bewilligungsinhaberinnen weitergibt:
    Name (lit a), Geschlecht (lit c), Geburtsdatum (lit d), Staatsangehörigkeit (lit g). Die Kontaktdaten (lit f), die die Person
    nach § 19 Abs 5 auch mitteilt, sind nicht genannt. -/
inductive Sperrangabe where
  | name
  | geschlecht
  | geburtsdatum
  | staatsangehoerigkeit
  | kontaktdaten
  deriving DecidableEq, Repr

def weitergegeben (stichtag : Datum) : Sperrangabe → Option Bool
  | a => if Datum.lt stichtag ⟨2019, 8, 7⟩ then none else some (a != .kontaktdaten)

example : weitergegeben ⟨2026, 3, 1⟩ .name = some true ∧ weitergegeben ⟨2026, 3, 1⟩ .staatsangehoerigkeit = some true ∧
    weitergegeben ⟨2026, 3, 1⟩ .kontaktdaten = some false ∧ weitergegeben ⟨2019, 1, 1⟩ .name = none := by decide

/-- § 26 Abs 9 Z 4: Sind Protokolldaten über Zugriffe noch aufzubewahren? Drei Jahre ab dem Tag des Protokolls (**Lesart:** der
    dritte Jahrestag zählt noch). Was danach geschieht, sagt Z 4 nicht (`offen`). `none`, wenn `tag` früher als das Protokoll oder als der 7. August 2019 ist. -/
def protokollAufbewahren (protokoll tag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨2019, 8, 7⟩ || Datum.lt tag protokoll then none
  else some (if Datum.le tag (Datum.plusJahre protokoll 3) then .ja else .offen)

example : protokollAufbewahren ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ = some .ja ∧ protokollAufbewahren ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ = some .offen ∧
    protokollAufbewahren ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = none := by decide

end AustrianLawLean.WrWettG.Aufsicht
