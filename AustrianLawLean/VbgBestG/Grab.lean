import AustrianLawLean.BgldLBG.Grab

/-!
# Vorarlberger Bestattungsgesetz: Enterdigung, Benützungsrecht an Grabstätten, Auflassung und Altrechte

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz über das Leichen- und Bestattungswesen (Bestattungsgesetz), Vorarlberg, Gesetzesnummer 20000387, Fassung
vom 25. Dezember 2026, CC BY 4.0. § 26 (`LVB40005468`), § 35 (`LVB40005472`), § 56 (`LVB40005481`), in dieser Fassung in Kraft
seit 14. August 2009; § 38 (`LVB40005434`), § 39 (`LVB40005435`), § 40 (`LVB40005436`), § 45 (`LVB40005440`), § 67
(`LVB40033030`: in Kraft am 31. Dezember 1969), § 66 (`LVB40005490`, in dieser Fassung in Kraft seit 1. Jänner 2014).

**§ 26 Abs 2:** „Die Genehmigung ist zu erteilen, wenn die Zustimmung der Angehörigen nach § 3 Abs. 2 vorliegt, die
Enterdigung zum Zwecke der Umbettung der Leiche in eine andere Grabstätte, zur Feststellung der Todesursache, zur Beisetzung
der Aschenreste in einem Sondergrab nach Abs. 4 oder aus sonstigen wichtigen Gründen vorgenommen werden soll und durch die
Enterdigung weder die Gesundheit noch die Pietät verletzt wird.“

**§ 26 Abs 3:** „Enterdigungen, die von der Friedhofverwaltung zum Zwecke der Umbettung der Leiche in eine andere innerhalb des
Friedhofes befindliche Grabstätte vorgenommen werden, bedürfen keiner Genehmigung nach Abs. 1.“

**§ 35 Abs 2:** „Liegt die letzte Bestattung weniger als 20 Jahre, im Falle einer Urnenbestattung in einem Erdgrab weniger als
fünf Jahre zurück, so darf die Auflassung erst nach Umbettung der Leichen durchgeführt werden, die innerhalb dieser Frist
bestattet wurden.“

**§ 38 Abs 3:** „so hat der Bürgermeister einem Ansuchen um Verlängerung stattzugeben, wenn bei gewöhnlicher Sterblichkeit
ausreichend Grabstätten zur Verfügung stehen.“ Abs 5: „Das Benützungsrecht muss vom Zeitpunkt der Vornahme einer Bestattung an
jeweils mindestens bis zum Ablauf der in der Friedhofsordnung festgelegten Mindestruhezeit aufrecht bleiben. Endet das
Benützungsrecht vor Ablauf der Mindestruhezeit, so ist es bis zum Ablauf derselben zu verlängern.“

§§ 38 bis 40 stehen im 2. Abschnitt ‚Benützungsrechte an gemeindlichen Bestattungsanlagen‘; § 35 (Auflassung durch
Beschluss der Gemeindevertretung) und die Friedhofsgebühren der §§ 43 bis 45 betreffen ebenfalls gemeindliche Anlagen. Die
Funktionen zu diesen Bestimmungen gelten nicht für kirchliche oder private Anlagen.

**§ 40 Abs 4:** „Grabdenkmäler, Grabeinfassungen und sonstige Grabgegenstände sind, sofern sie nicht von der Gemeinde
beigestellt wurden, vom bisherigen Benützungsberechtigten binnen drei Monaten nach Erlöschen des Benützungsrechtes zu
entfernen. Andernfalls hat die Gemeinde diese Gegenstände auf Kosten des Benützungsberechtigten von der Grabstätte zu
entfernen. Wenn die so entfernten Gegenstände vom Benützungsberechtigten nicht innerhalb von einem Monat übernommen werden,
gehen sie in das Eigentum der Gemeinde über.“ Abs 2 verlangt die Mitteilung „mindestens sechs Monate vorher“.

**§ 45 Abs 1:** „Die Gebühr für die Verlängerung des Benützungsrechtes an einer Grabstätte darf nicht höher als die
Grabstättengebühr sein.“

**§ 66 Abs 3:** „Auf unbegrenzte Zeit eingeräumte Benützungsrechte erlöschen, soferne sie nicht nach § 38 Abs. 3 verlängert
werden, binnen 30 Jahren nach dem Inkrafttreten dieses Gesetzes.“

## Geltungsbeginn

In Kraft seit 31. Dezember 1969. Die §§ 26, 35 und 56 gelten in dieser Fassung seit 14. August 2009 (davor etwa § 26 in
`LVB40024487` ohne das Sondergrab); die übrigen modellierten Bestimmungen nach ihrem Inkrafttreten. Jede Funktion sagt für Tage
davor nichts (`none`).

## Rechnung (Lesarten)

* Fristen, nach deren Ablauf eine Handlung der bisher berechtigten Person zu spät ist oder etwas verfällt (`nachFristende`): Ob das
  Ende nach § 33 Abs 2 AVG auf den nächsten Werktag rückt, sagt das Gesetz nicht; dazwischen ist das Ergebnis `offen`.
* „Mindestens sechs Monate vor“: `BgldLBG.Grab.mindestensMonateVor`, mit offenem Bereich, wenn das zurückgerechnete Ende auf
  einen Werktag rücken könnte.
* § 35 Abs 2 Satz 1 nennt „wenn die letzte Bestattung mindestens 20 Jahre zurückliegt, für die Aufrechterhaltung der Anlage
  kein Bedarf mehr besteht oder die Anlage den Anforderungen nach § 29 Abs. 2 nicht mehr entspricht“: Ein Grund genügt.
* § 26 Abs 2 und 3 nennen die Umbettung „der Leiche“. Für eine Urne gilt Abs 3 nicht, und ob die Umbettung einer Urne ein
  tragender Grund ist, ist `offen`.
* § 38 Abs 5: Die Dauer wird bis zum Ablauf der Mindestruhezeit verlängert, nie verkürzt.
* § 66 Abs 3 betrifft Grabstätten in Friedhöfen von Gemeinden (bei Übernahme eines konfessionellen Friedhofs sinngemäß, Abs 4,
  nicht modelliert). Unbegrenzte Altrechte erlöschen spätestens mit dem 31. Dezember 1999 (30 Jahre nach dem 31. Dezember 1969);
  wann innerhalb dieser Zeit, sagt das Gesetz nicht. Ab 1. Jänner 2000 sind sie ohne Verlängerung erloschen.
* § 40 Abs 4: drei Monate zur Entfernung, dann ein Monat zur Übernahme; am letzten Tag ist noch nichts verfallen.

## Rechtsprechung

**VwGH 18. 3. 2003, 2001/11/0286** (ECLI:AT:VWGH:2003:2001110286.X00), zur Fassung LGBl. Nr. 41/1996: Die Genehmigung nach
§ 26 Abs 2 hängt an der Zustimmung der Angehörigen nach § 3 Abs 2; das Antragsrecht ist nicht auf diese beschränkt. Rechte
als Angehörige stehen nach § 3 Abs 6 nur denen zu, die rechtzeitig für die Bestattung sorgen. Das Modell nimmt die Zustimmung
dieser Angehörigen als Eingabe (`zustimmung`) und prüft keine Antragsberechtigung. Abfragen am 25. 12. 2026 bei Vwgh, Lvwg,
Vfgh und Justiz nach dem Gesetzesnamen (keine Rechtssätze) sowie nach ‚Enterdigung‘ und ‚Benützungsrecht AND Grabstelle‘.

## Nicht modelliert

* §§ 1 bis 25 (Verfügung über die Leiche, Totenbeschau, Obduktion, Aufbahrung, Feuerbestattung; Fristen in
  `VbgBestG/Fristen.lean`), § 27 bis § 34 (Bestattungsanlagen, Friedhofsordnung), § 36, § 37 und § 37a.
* § 41 (ab der Stilllegung nur noch Ausgestaltung und Instandhaltung).
* § 38 Abs 1, 2 und 4, § 39 Abs 1, § 40 Abs 1 und 3, § 42 bis § 44, §§ 46 bis 55, § 56 Abs 1, §§ 57 bis 64, § 66 Abs 1, 2 und 4 bis 8.
-/

-- Modultabelle: §§ 26, 35, 38, 39, 40, 45, 66 Vorarlberger Bestattungsgesetz | `genehmigung_gebunden`, `altrecht_erloschen`, `auflassung_faelle`

namespace AustrianLawLean.VbgBestG.Grab

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten des Gesetzes. -/
def inKraft : Datum := ⟨1969, 12, 31⟩

/-- Inkrafttreten der heutigen Fassung der §§ 26, 35 und 56. -/
def inKraft2009 : Datum := ⟨2009, 8, 14⟩

/-- Ergebnis nur für Tage ab `beginn`. -/
def ab {α : Type} (beginn stichtag : Datum) (f : α) : Option α :=
  if Datum.le beginn stichtag then some f else none

/-- Zweck der Enterdigung (§ 26 Abs 2). -/
inductive Zweck where
  | umbettung
  | todesursache
  | sondergrabAsche
  /-- Sonstige Gründe: ob sie wichtig sind, ist eine Wertung. -/
  | sonstige (wichtig : Wertung)

/-- Trägt der Zweck? -/
def Zweck.traegt : Zweck → Wertung
  | .umbettung => .ja
  | .todesursache => .ja
  | .sondergrabAsche => .ja
  | .sonstige w => w

/-- § 26 Abs 2 verweist auf das Sondergrab „nach Abs. 4“; dort dürfen Aschenreste nur beigesetzt werden, „wenn die für den
Friedhof festgelegte Mindestruhezeit abgelaufen ist“. -/
def Zweck.nurNachRuhezeit : Zweck → Bool
  | .sondergrabAsche => true
  | _ => false

/-- Ergebnis (§ 26 Abs 1 bis 3). -/
inductive Enterdigung where
  /-- Behördlich angeordnet: keine Genehmigung nötig. -/
  | behoerdlich
  /-- Umbettung innerhalb des Friedhofs durch die Verwaltung (Abs 3): keine Genehmigung; `anzeigen`: vor Ablauf der
  Mindestruhezeit ist sie dem Bürgermeister anzuzeigen. -/
  | ohneGenehmigung (anzeigen : Bool)
  | zuGenehmigen
  /-- Keine Genehmigung: Eine Voraussetzung fehlt, die Enterdigung ist so nicht zu bewilligen. -/
  | keinAnspruch
  | offen
  deriving DecidableEq, Repr

/-- Was enterdigt wird (§ 26 Abs 1 Satz 2: Entnahme eines Sarges oder einer Urne). -/
inductive Gegenstand where
  | leiche
  | urne
  deriving DecidableEq, Repr

/-- § 26. `zustimmung`: die Angehörigen nach § 3 Abs 2 stimmen zu; `verletzt`: Gesundheit oder Pietät würden verletzt;
`verwaltungsUmbettung`: Umbettung durch die Friedhofsverwaltung innerhalb des Friedhofs; `vorRuhezeit`. -/
def enterdigung (stichtag : Datum) (g : Gegenstand) (behoerdlich verwaltungsUmbettung vorRuhezeit zustimmung : Bool)
    (zweck : Zweck) (verletzt : Wertung) : Option Enterdigung :=
  ab inKraft2009 stichtag <|
    let traegt := match g, zweck with
      | .urne, .umbettung => Wertung.offen
      | _, _ => zweck.traegt
    if behoerdlich then .behoerdlich
    else if verwaltungsUmbettung && g == .leiche then .ohneGenehmigung vorRuhezeit
    else if !zustimmung || (vorRuhezeit && zweck.nurNachRuhezeit) || traegt = .nein || verletzt = .ja then
      .keinAnspruch
    else if traegt = .offen || verletzt = .offen then .offen
    else .zuGenehmigen

/-- § 26 Abs 4: Asche ohne Urne in ein Sondergrab nur nach Ablauf der festgelegten Mindestruhezeit. -/
def ascheOhneUrneImSondergrab (stichtag : Datum) (mindestruhezeitAbgelaufen : Bool) : Option Bool :=
  ab inKraft2009 stichtag mindestruhezeitAbgelaufen

/-- § 38 Abs 3 Satz 2 und Abs 5 Satz 2: Muss verlängert werden? Entweder endet das Recht vor Ablauf der Mindestruhezeit, oder
es liegt ein Ansuchen vor, die Friedhofsordnung lässt die Verlängerung zu und es gibt genug Grabstätten. `false` sagt nur, dass
keine Pflicht besteht. -/
def verlaengerungPflicht (stichtag : Datum) (ansuchen ordnungLaesstZu genugGrabstaetten endetVorRuhezeit : Bool) : Option Bool :=
  ab inKraft stichtag (endetVorRuhezeit || (ansuchen && ordnungLaesstZu && genugGrabstaetten))

/-- § 38 Abs 5: Das Recht muss mindestens bis zum Ablauf der Mindestruhezeit ab der Bestattung aufrecht bleiben. -/
def aufrechtBis (bisherigesEnde bestattung : Datum) (ruhezeitJahre : Nat) : Option Datum :=
  ab inKraft bestattung
    (if Datum.lt bisherigesEnde (bestattung.plusJahre ruhezeitJahre) then bestattung.plusJahre ruhezeitJahre
     else bisherigesEnde)

/-- § 39 Abs 2: Nach dem Tod der berechtigten Person gilt ihre Anordnung, sonst die gesetzlichen Erben. -/
inductive Uebergang where
  | anordnung
  | gesetzlicheErben
  deriving DecidableEq, Repr

/-- § 39 Abs 2. -/
def uebergangNachTod (stichtag : Datum) (anordnung : Bool) : Option Uebergang :=
  ab inKraft stichtag (if anordnung then .anordnung else .gesetzlicheErben)

/-- § 40 Abs 2: Mitteilung mindestens sechs Monate vor dem Erlöschen durch Zeitablauf oder Auflassung. -/
def mitteilungRechtzeitig (stichtag mitteilung ende : Datum) : Option Wertung :=
  ab inKraft stichtag (BgldLBG.Grab.mindestensMonateVor 6 mitteilung ende)

/-- § 40 Abs 4: Gehen die von der Gemeinde entfernten Gegenstände in ihr Eigentum über? Die Gemeinde durfte sie nach den drei
Monaten entfernen; dann läuft ein Monat für die Übernahme. `entfernt`: Tag der Entfernung durch die Gemeinde. -/
def eigentumDerGemeinde (stichtag entfernt : Datum) (uebernommen : Bool) : Option Wertung :=
  ab inKraft stichtag (Wertung.und (Wertung.ofBool (!uebernommen))
    (BgldLBG.Grab.nachFristende (entfernt.plusMonate 1) stichtag))

/-- § 40 Abs 4 Satz 1: Muss die bisher berechtigte Person die Gegenstände entfernen (binnen drei Monaten ab dem Erlöschen)?
Nicht, wenn die Gemeinde sie beigestellt hat. -/
def berechtigterMussEntfernen (stichtag : Datum) (vonGemeindeBeigestellt : Bool) : Option Bool :=
  ab inKraft stichtag (!vonGemeindeBeigestellt)

/-- § 40 Abs 4 Satz 2: Muss die Gemeinde entfernen? Erst nach den drei Monaten, wenn die Gegenstände weder von ihr beigestellt
noch schon entfernt sind. -/
def gemeindeMussEntfernen (stichtag erloschen : Datum) (vonGemeindeBeigestellt bereitsEntfernt : Bool) : Option Wertung :=
  ab inKraft stichtag (Wertung.und (Wertung.ofBool (!vonGemeindeBeigestellt && !bereitsEntfernt))
    (BgldLBG.Grab.nachFristende (erloschen.plusMonate 3) stichtag))

/-- § 45 Abs 1 (die anteilige Gebühr nach Abs 2 ist nicht modelliert): Verlängerungsgebühr nicht höher als die Grabstättengebühr (Cent). -/
def verlaengerungsgebuehrZulaessig (stichtag : Datum) (grabstaette verlaengerung : Nat) : Option Bool :=
  ab inKraft stichtag (decide (verlaengerung ≤ grabstaette))

/-- § 35 Abs 2 Satz 1: Darf die Auflassung beschlossen werden? -/
def auflassungBeschliessbar (stichtag letzteBestattung : Datum) (keinBedarf anforderungenNichtErfuellt : Bool) : Option Bool :=
  ab inKraft2009 stichtag
    (Datum.le (letzteBestattung.plusJahre 20) stichtag || keinBedarf || anforderungenNichtErfuellt)

/-- § 35 Abs 2 Satz 2 und § 56 Abs 2: Ist vor der Durchführung umzubetten, was am Tag `bestattung` bestattet wurde?
`urneImErdgrab`: Urnenbestattung in einem Erdgrab (fünf statt zwanzig Jahre). -/
def umbettungNoetig (stichtag bestattung : Datum) (urneImErdgrab : Bool) : Option Bool :=
  ab inKraft2009 stichtag (Datum.lt stichtag (bestattung.plusJahre (if urneImErdgrab then 5 else 20)))

/-- § 66 Abs 3 (Grabstätten in Friedhöfen von Gemeinden): Ist ein vor dem 31. Dezember 1969 auf unbegrenzte Zeit eingeräumtes
Recht ohne Verlängerung erloschen? `none`: bis zum 31. Dezember 1999 sagt das Gesetz nur, dass es „binnen 30 Jahren“ erlischt;
für ein verlängertes Recht (Dauer nach § 38) und für einen später von der Gemeinde übernommenen konfessionellen Friedhof
(Abs 4: Frist ab der Übernahme) rechnet die Funktion nicht. -/
def altrechtErloschen (stichtag : Datum) (verlaengert spaeterUebernommen : Bool) : Option Bool :=
  if verlaengert || spaeterUebernommen then none
  else if Datum.lt ⟨1999, 12, 31⟩ stichtag then some true else none

/-! ## Sätze -/

/-- Zustimmung, tragender Zweck und keine Verletzung: Dann ist zu genehmigen. Ohne Zustimmung nie, auch bei offenem Rest. -/
theorem genehmigung_gebunden :
    enterdigung ⟨2026, 1, 1⟩ .leiche false false false true .umbettung .nein = some .zuGenehmigen ∧
    enterdigung ⟨2026, 1, 1⟩ .leiche false false false false (.sonstige .offen) .offen = some .keinAnspruch ∧
    enterdigung ⟨2026, 1, 1⟩ .leiche false false false true (.sonstige .nein) .nein = some .keinAnspruch ∧
    enterdigung ⟨2026, 1, 1⟩ .leiche false false false true .todesursache .ja = some .keinAnspruch ∧
    enterdigung ⟨2026, 1, 1⟩ .leiche false false false true .sondergrabAsche .offen = some .offen ∧
    enterdigung ⟨2026, 1, 1⟩ .leiche false false true true .sondergrabAsche .nein = some .keinAnspruch ∧
    enterdigung ⟨2026, 1, 1⟩ .leiche false false false true (.sonstige .offen) .nein = some .offen := by decide

/-- Ohne Genehmigung: die behördliche Anordnung und die Umbettung einer Leiche durch die Verwaltung, die vor Ablauf der Mindestruhezeit
anzuzeigen ist. Vor dem 14. August 2009 sagt das Modell nichts. -/
theorem ohne_genehmigung :
    enterdigung ⟨2026, 1, 1⟩ .leiche true false false false .umbettung .ja = some .behoerdlich ∧
    enterdigung ⟨2026, 1, 1⟩ .leiche false true true false .umbettung .offen = some (.ohneGenehmigung true) ∧
    enterdigung ⟨2026, 1, 1⟩ .leiche false true false false .umbettung .offen = some (.ohneGenehmigung false) ∧
    enterdigung ⟨2009, 8, 13⟩ .leiche false false false true .umbettung .nein = none ∧
    enterdigung ⟨2026, 1, 1⟩ .urne false true false true .umbettung .nein = some .offen ∧
    enterdigung ⟨2026, 1, 1⟩ .urne false true false false .todesursache .nein = some .keinAnspruch ∧
    ascheOhneUrneImSondergrab ⟨2026, 1, 1⟩ false = some false := by decide

/-- Bestattung am 2. März 2026, Mindestruhezeit zehn Jahre: Ein 2030 endendes Recht reicht bis 2. März 2036, ein bis 2040
laufendes bleibt. -/
theorem ruhezeit_haelt :
    aufrechtBis ⟨2030, 1, 1⟩ ⟨2026, 3, 2⟩ 10 = some ⟨2036, 3, 2⟩ ∧
    aufrechtBis ⟨2040, 1, 1⟩ ⟨2026, 3, 2⟩ 10 = some ⟨2040, 1, 1⟩ ∧
    verlaengerungPflicht ⟨2026, 1, 1⟩ true true true false = some true ∧
    verlaengerungPflicht ⟨2026, 1, 1⟩ true true false false = some false ∧
    verlaengerungPflicht ⟨2026, 1, 1⟩ true false true false = some false ∧
    verlaengerungPflicht ⟨2026, 1, 1⟩ false true true false = some false ∧
    verlaengerungPflicht ⟨2026, 1, 1⟩ false false false true = some true := by decide

/-- Nachfolge, Mitteilung, Entfernung, Eigentum der Gemeinde und Gebühr an den Grenzen. -/
theorem erloeschen_und_gebuehr :
    uebergangNachTod ⟨2026, 1, 1⟩ true = some .anordnung ∧ uebergangNachTod ⟨2026, 1, 1⟩ false = some .gesetzlicheErben ∧
    mitteilungRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = some .ja ∧
    mitteilungRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩ = some .nein ∧
    berechtigterMussEntfernen ⟨2027, 4, 1⟩ false = some true ∧ berechtigterMussEntfernen ⟨2027, 4, 1⟩ true = some false ∧
    gemeindeMussEntfernen ⟨2027, 4, 1⟩ ⟨2026, 12, 31⟩ false false = some .ja ∧
    gemeindeMussEntfernen ⟨2027, 3, 31⟩ ⟨2026, 12, 31⟩ false false = some .nein ∧
    gemeindeMussEntfernen ⟨2027, 4, 1⟩ ⟨2026, 12, 31⟩ true false = some .nein ∧
    gemeindeMussEntfernen ⟨2027, 4, 1⟩ ⟨2026, 12, 31⟩ false true = some .nein ∧
    eigentumDerGemeinde ⟨2027, 5, 2⟩ ⟨2027, 4, 1⟩ false = some .offen ∧
    eigentumDerGemeinde ⟨2027, 5, 4⟩ ⟨2027, 4, 1⟩ false = some .ja ∧
    eigentumDerGemeinde ⟨2027, 5, 1⟩ ⟨2027, 4, 1⟩ false = some .nein ∧
    eigentumDerGemeinde ⟨2027, 5, 2⟩ ⟨2027, 4, 1⟩ true = some .nein ∧
    verlaengerungsgebuehrZulaessig ⟨2026, 1, 1⟩ 30000 30000 = some true ∧
    verlaengerungsgebuehrZulaessig ⟨2026, 1, 1⟩ 30000 30001 = some false := by decide

/-- Auflassung: 20 Jahre nach der letzten Bestattung, sonst bei fehlendem Bedarf oder Mängeln; die kurz zurückliegenden
Bestattungen sind umzubetten (Urne im Erdgrab: fünf Jahre). -/
theorem auflassung_faelle :
    auflassungBeschliessbar ⟨2040, 1, 1⟩ ⟨2020, 1, 1⟩ false false = some true ∧
    auflassungBeschliessbar ⟨2039, 12, 31⟩ ⟨2020, 1, 1⟩ false false = some false ∧
    auflassungBeschliessbar ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ true false = some true ∧
    auflassungBeschliessbar ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ false true = some true ∧
    umbettungNoetig ⟨2039, 12, 31⟩ ⟨2020, 1, 1⟩ false = some true ∧
    umbettungNoetig ⟨2040, 1, 1⟩ ⟨2020, 1, 1⟩ false = some false ∧
    umbettungNoetig ⟨2024, 12, 31⟩ ⟨2020, 1, 1⟩ true = some true ∧
    umbettungNoetig ⟨2025, 1, 1⟩ ⟨2020, 1, 1⟩ true = some false := by decide

/-- Unbegrenzte Altrechte: ab 1. Jänner 2000 ohne Verlängerung erloschen; vorher sagt das Modell nichts. -/
theorem altrecht_erloschen :
    altrechtErloschen ⟨2000, 1, 1⟩ false false = some true ∧ altrechtErloschen ⟨1999, 12, 31⟩ false false = none ∧
    altrechtErloschen ⟨2026, 1, 1⟩ true false = none ∧ altrechtErloschen ⟨2026, 1, 1⟩ false true = none := by decide

/-- Die §§ 38 und 40 gelten schon vor 2009. -/
example : verlaengerungPflicht ⟨1980, 1, 1⟩ true true true false = some true ∧
    berechtigterMussEntfernen ⟨1980, 1, 1⟩ false = some true ∧
    gemeindeMussEntfernen ⟨1980, 5, 1⟩ ⟨1980, 1, 1⟩ false false = some .ja := by decide +kernel

end AustrianLawLean.VbgBestG.Grab
