import AustrianLawLean.WrProstG.Querschnitt

/-!
# Wiener Prostitutionsgesetz 2011 – Lokale, Betreiber, Kontaktverbot, Daten und Sicherstellung

Fassung: RIS, Landesrecht konsolidiert Wien, „Fassung vom 26.12.2026“; Gesetzesnummer 20000170. Dokumentnummern:
§ 4 LWI40016024, § 5 LWI40016025, § 6 LWI40016026, § 7 LWI40016027, § 8 LWI40016028, § 9 LWI40016029 (je in Kraft seit 1. Juni
2023), § 15 LWI40016035, § 17 LWI40016036, § 19 LWI40016039 (seit 1. Juni 2023), § 16 LWI40003241. Abgefragt am 26. Dezember 2026.

§ 5 Abs 7 WPG 2011: „Die im Abs. 5 und Abs. 6 genannten Personen haben vor einer Wiederaufnahme der Prostitutionsausübung eine
Meldung gemäß Abs. 1 zu erstatten.“

§ 6 Abs 2 WPG 2011: „Die Ausübung der Prostitution in Gebäuden, Gebäudeteilen oder anderen ortsfesten baulichen Strukturen, die nicht
die Bedingungen des Abs. 1 erfüllen, ist nur in den Räumen derjenigen Person zulässig, welche die Dienstleistung einer die
Prostitution ausübenden Person in Anspruch nimmt.“

§ 17 Abs 2 lit d und f erfassen den Betrieb „entgegen Bestimmungen einer gemäß § 6 Abs. 3 erlassenen Verordnung“ und „in der
geänderten Form vor der rechtskräftigen bescheidmäßigen Kenntnisnahme der erfolgten Änderungen durch die Behörde gemäß § 7
Abs. 3a“.

§ 7 Abs 3 WPG 2011: „Mit dem Betrieb des Prostitutionslokals darf erst ab der rechtskräftigen Kenntnisnahme der Anzeige begonnen
werden.“

§ 7 Abs 3b WPG 2011: „Unabhängig von einer Anzeige gemäß Abs. 2 lit. b) erlischt die bescheidmäßige Kenntnisnahme des
Prostitutionslokals jedenfalls, wenn dieses mehr als ein Jahr nicht betrieben wird.“

§ 8 Abs 3 WPG 2011: „Im Falle besonderer Erschwernisgründe bei der Tatbegehung gelten lit. b) und lit. c) auch bei Vorliegen jeweils
nur eines schwerwiegenden Verstoßes als verwirklicht.“

§ 16 WPG 2011: „Außerhalb der gemäß § 9 erlaubten Bereiche für Straßenprostitution sowie in Prostitutionslokalen, deren Betrieb gemäß
§ 6 Abs. 1 lit. a) oder c) unzulässig ist, dürfen Freierinnen und Freier (§ 2 Abs. 9) mit Personen, die Prostitution anbahnen oder
ausüben, zum Zweck der Inanspruchnahme von Dienstleistungen keinen Kontakt aufnehmen. Die Kontaktaufnahme über Telefon, E-Mail oder
sonstige Kommunikationsmedien wird hiervon nicht erfasst.“

§ 19 Abs 4 WPG 2011: „Spätestens ein Jahr nach der Sperre des Zugriffes sind die Daten auch physisch zu löschen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* VwGH 30. 3. 2017, Ro 2015/03/0036 (`ECLI:AT:VWGH:2017:RO2015030036.J05`): § 17 Abs 2 richtet sich »inhaltlich, ungeachtet
  seines umfassenden Wortlauts, nicht an alle Verantwortliche iSd § 2 Abs 6 Wr ProstG 2011« (`abs2Hoechststrafe`).
* VwGH 8. 3. 2023, Ra 2022/03/0274 (`ECLI:AT:VWGH:2023:RA2022030274.L01`), **nicht angewandt**: Der Rechtssatz zum Verhältnis
  von § 17 Abs 2 lit c zu Abs 1 lit b betrifft die frühere Fassung, in der lit c den Betrieb entgegen der Verordnung über die
  Sicherheitsvorkehrungen erfasste (heute lit d; lit c ist jetzt der Betrieb nach angezeigter Stilllegung) und § 12 Abs 1 über
  § 9 Abs 5 auf diese Vorkehrungen verwies. Ob er auf die geltende Fassung übertragbar ist, entscheidet das Modell nicht.
* LVwG Wien, 15. 7. 2025, VGW-001/101/911/2025 (Rechtssätze zu § 2 Abs 6): Verstöße gegen das Gesetz treffen nicht nur den
  eigentlichen Betreiber; wer als Hauptmieter faktisch über das Lokal verfügt, ist verantwortlich. Die Entscheidung wendet
  § 17 Abs 2 lit a auf eine solche Person als Betreiber an, im Einklang mit VwGH Ro 2015/03/0036.
* LVwG Wien, VGW-122/043/15975/2022 und VGW-122/008/9866/2019 (Rechtssätze zur Schließung nach § 14): Der Auftrag kann sich
  an die Eigentümerin richten, und geschlossen werden kann nur das ganze Lokal. Die Schließung ist hier Eingabe.
* VwGH, VfGH, Justiz und LVwG: Suche ‚Wiener Prostitutionsgesetz‘ und nach den Normen §§ 5 bis 8, 14 bis 16 (Suchstand 26. 12. 2026).
  Zu § 8 und § 16 kein Rechtssatz.

## Geltungsbeginn

Die Fassungen der §§ 4 bis 9, 15, 17 und 19 stehen im RIS seit dem 1. Juni 2023 (LGBl. Nr. 8/2023). Frühere Fassungen sind nicht
gelesen; die Funktionen mit Stichtag oder Ereignistag geben für frühere Tage `none`, die übrigen rechnen die geltende Fassung. § 20 Abs 3 (Anpassung der beim Inkrafttreten 2011 bestehenden Lokale
binnen eines Jahres) ist abgelaufen.

## Befunde

* **Außerhalb eines geeigneten Lokals bleibt nur der Raum des Kunden:** Erfüllt ein Gebäude § 6 Abs 1 nicht, ist die Ausübung dort nur in
  den Räumen der Person zulässig, die die Dienstleistung in Anspruch nimmt (§ 6 Abs 2; `ausuebung_nur_beim_kunden`).
* **Ein einzelner schwerwiegender Verstoß erfüllt lit b oder c nur bei besonderen Erschwernisgründen** (§ 8 Abs 3 letzter Satz;
  `ein_verstoss_mit_erschwernis`). Ohne sie bleibt nach der mit „insbesondere“ eingeleiteten Aufzählung offen, ob die
  Zuverlässigkeit fehlt. Zwei Verstöße genügen.
* **Die Kenntnisnahme erlischt nach mehr als einem Jahr ohne Betrieb**, auch wenn die Stilllegung nie angezeigt wurde
  (§ 7 Abs 3b letzter Satz).

**Wortlautfrage ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 16 verbietet die Kontaktaufnahme „Außerhalb der gemäß § 9
erlaubten Bereiche für Straßenprostitution sowie in Prostitutionslokalen, deren Betrieb gemäß § 6 Abs. 1 lit. a) oder c)
unzulässig ist“. Wörtlich liegt auch ein zulässiges Lokal außerhalb der erlaubten Straßenbereiche; dass dort Kontakt verboten wäre,
widerspräche dem zweiten Halbsatz. Das Modell gibt für ein Lokal, dessen Betrieb nicht nach lit a oder c unzulässig ist, `offen`.

## Nicht modelliert

* § 5 Abs 1 bis 4 (Inhalt der Meldung, Beratung, Weitergabe) und Abs 6 (Löschung bei Beendigung).
* § 7 Abs 1 (Beilagen der Anzeige), Abs 2 lit a und g, Abs 3 Satz 1 und 2, Abs 4 bis 6 und § 7 Abs 3a (siehe `WrProstG.Querschnitt`).
* § 8 Abs 2 (juristische Personen und Personengesellschaften).
* § 8 Abs 4 Satz 2 (Bestellung für mehrere Lokale derselben Person).
* § 11 Abs 1 (Erteilung von Aufträgen), § 13 (Untersagung), § 15 Abs 1, 2, 4 bis 6 (Zutritt, Zwang), § 17 Abs 9 bis 12, § 18.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 7, 8, 15, 16, 17 und 19 WPG 2011 (Lokale und Betreiber) | `ausuebung_nur_beim_kunden`, `ein_verstoss_mit_erschwernis`

namespace AustrianLawLean.WrProstG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam (zeitfolge bisFristende)

/-- Die Fassung LGBl. Nr. 8/2023 gilt am Stichtag (seit 1. Juni 2023). -/
def ab2023 (t : Datum) : Bool := zeitfolge ⟨2023, 6, 1⟩ t

/-! ## Meldung der ausübenden Person (§ 5) -/

/-- § 5 Abs 5 und 7: Ist vor der Wiederaufnahme eine neue Meldung nach Abs 1 nötig? Ja, wenn die Person die Beendigung bekannt gegeben
hat (Abs 6) oder ohne diese Mitteilung länger als sechs Monate nicht zur Kontrolluntersuchung erschienen ist (Abs 5), auch wenn sie
seither wieder untersucht wurde. Beide Angaben gelten nur für die Zeit seit der letzten Meldung; wer seither neu gemeldet hat, gibt
`false` an. Eingaben: die Mitteilung der Beendigung, eine frühere solche Lücke seit der letzten Meldung, der
Tag der letzten Kontrolluntersuchung und der Stichtag. Die sechs Monate sind `Datum.plusMonate` (Zählweise als Lesart); ob das Ende
auf einen Werktag rückt, ist offen. -/
def neueMeldungNoetig (beendigungGemeldet frueherSechsMonateGefehlt : Bool) (letzteKontrolle stichtag : Datum) : Option Wertung :=
  if ab2023 stichtag && zeitfolge letzteKontrolle stichtag then
    if beendigungGemeldet || frueherSechsMonateGefehlt then some .ja
    else some (Wertung.nicht (bisFristende (Datum.plusMonate letzteKontrolle 6) stichtag))
  else none

/-- Grenzen: letzte Kontrolle am 2. März 2026: am 2. September 2026 (Ende der sechs Monate) keine neue Meldung, am 3. September schon.
Mit Mitteilung der Beendigung oder früherer Lücke sofort. -/
theorem neue_meldung_grenze :
    neueMeldungNoetig false false ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some .nein ∧
    neueMeldungNoetig false false ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some .ja ∧
    neueMeldungNoetig true false ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    neueMeldungNoetig false true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja := by decide +kernel

example : neueMeldungNoetig true false ⟨2023, 1, 2⟩ ⟨2023, 5, 31⟩ = none := by decide

/-! ## Wo die Prostitution ausgeübt werden darf (§ 6) -/

/-- Die Bedingungen des § 6 Abs 1 für ein Gebäude als Prostitutionslokal. -/
structure Lokalbedingungen where
  /-- lit a: unmittelbarer und gesonderter Zugang zur öffentlichen Fläche. -/
  eigenerZugang : Bool
  /-- lit c: es handelt sich nicht um einen Bahnhof oder ein Stationsgebäude. -/
  keinBahnhof : Bool
  /-- lit d: ausreichende Einrichtungen, Sicherheitsvorkehrungen und Hygiene (Wertung). -/
  einrichtungen : Wertung
  /-- lit e: Jugendschutz gewahrt, keine unzumutbare Belästigung der Anrainer (Wertung). -/
  jugendUndAnrainer : Wertung

/-- § 6 Abs 1: erfüllt das Gebäude die Bedingungen der lit a, c, d und e (lit b ist entfallen)? Ein feststehender Mangel der lit a
oder c ergibt `nein`, auch bei offenen Wertungen. -/
def lokalGeeignet (l : Lokalbedingungen) : Wertung :=
  Wertung.und (Wertung.ofBool l.eigenerZugang)
    (Wertung.und (Wertung.ofBool l.keinBahnhof) (Wertung.und l.einrichtungen l.jugendUndAnrainer))

/-- Ein Lokal, das alle Bedingungen erfüllt. -/
def beispielLokal : Lokalbedingungen :=
  { eigenerZugang := true, keinBahnhof := true, einrichtungen := .ja, jugendUndAnrainer := .ja }

/-- § 6 Abs 1 und 2 (mit § 4 Abs 2): Ist die Ausübung in einem Gebäude zulässig? In einem geeigneten Lokal ja (soweit die übrigen
Regeln nicht entgegenstehen, etwa §§ 4, 7 und 13, die diese Funktion nicht prüft; daher der Name); in einem ungeeigneten Gebäude nur in den Räumen der
Person, die die Dienstleistung in Anspruch nimmt. `raeumeDesKunden` ist die Tatsache, ob die Ausübung dort stattfindet.
`none`: Stichtag vor dem 1. Juni 2023. -/
def ausuebungNach6 (stichtag : Datum) (l : Lokalbedingungen) (raeumeDesKunden : Bool) : Option Wertung :=
  if ab2023 stichtag then some (Wertung.oder (Wertung.ofBool raeumeDesKunden) (lokalGeeignet l)) else none

/-- § 6 Abs 2: Erfüllt das Gebäude die Bedingungen nicht, ist die Ausübung genau in den Räumen des Kunden zulässig. -/
theorem ausuebung_nur_beim_kunden (stichtag : Datum) (l : Lokalbedingungen) (r : Bool) (h : lokalGeeignet l = .nein)
    (hs : ab2023 stichtag = true) : ausuebungNach6 stichtag l r = some (Wertung.ofBool r) := by
  cases r <;> simp [ausuebungNach6, hs, h] <;> rfl

example : ausuebungNach6 ⟨2026, 1, 1⟩ { beispielLokal with keinBahnhof := false } false = some .nein ∧
    ausuebungNach6 ⟨2026, 1, 1⟩ { beispielLokal with keinBahnhof := false } true = some .ja ∧
    ausuebungNach6 ⟨2026, 1, 1⟩ beispielLokal false = some .ja ∧
    ausuebungNach6 ⟨2026, 1, 1⟩ { beispielLokal with einrichtungen := .offen } false = some .offen ∧
    ausuebungNach6 ⟨2023, 5, 31⟩ beispielLokal true = none := by decide

/-! ## Betrieb eines Lokals (§ 7) -/

/-- Die Tatsachen, von denen der Beginn oder Weiterbetrieb nach § 7 Abs 3, 3b und 3c abhängt. -/
structure Betriebslage where
  /-- § 7 Abs 3: Die Kenntnisnahme der Anzeige dieses Betreibers ist rechtskräftig. -/
  kenntnisnahmeRechtskraeftig : Bool
  /-- § 7 Abs 3b Satz 1: Nach einer Anzeige der Stilllegung nach Abs 2 lit b fehlt noch die neue Anzeige nach Abs 1 oder deren
  rechtskräftige Kenntnisnahme. -/
  stilllegungOhneNeueKenntnisnahme : Bool
  /-- § 7 Abs 3c: Der Betreiber hat gewechselt und der neue hat noch keine eigene rechtskräftige Kenntnisnahme. -/
  wechselOhneNeueKenntnisnahme : Bool
  /-- § 13 Abs 6 und § 17 Abs 2 lit b: Eine vollstreckbare Untersagung liegt vor. Der Bescheid ist sofort vollstreckbar, auch während
  einer Beschwerde. -/
  untersagt : Bool
  /-- § 14 und § 17 Abs 2 lit e: Das Lokal ist behördlich geschlossen. -/
  geschlossen : Bool
  /-- § 11 Abs 2: Ein Auftrag nach § 11 Abs 1 (Einrichtungen und Vorkehrungen) wurde nicht fristgerecht erfüllt; ab dann ist die
  weitere Verwendung zur Ausübung der Prostitution unzulässig. -/
  auftragNichtErfuellt : Bool
  /-- § 7 Abs 3a und § 17 Abs 2 lit f: Das Lokal wird in einer geänderten Form betrieben, deren Änderung die Behörde noch nicht
  rechtskräftig zur Kenntnis genommen hat. Der unveränderte, schon zur Kenntnis genommene Betrieb ist davon nicht erfasst. -/
  geaendertOhneKenntnisnahme : Bool
  /-- § 17 Abs 2 lit d: Der Betrieb verstößt gegen eine Verordnung nach § 6 Abs 3 (deren Inhalt ist nicht modelliert). -/
  verordnungsverstoss : Wertung

/-- Eine Lage, in der betrieben werden darf. -/
def beispielBetriebslage : Betriebslage :=
  { kenntnisnahmeRechtskraeftig := true, stilllegungOhneNeueKenntnisnahme := false,
    wechselOhneNeueKenntnisnahme := false, untersagt := false, geschlossen := false,
    auftragNichtErfuellt := false, geaendertOhneKenntnisnahme := false, verordnungsverstoss := .nein }

/-- § 7 Abs 3b letzter Satz: Ist die Kenntnisnahme erloschen, weil das Lokal mehr als ein Jahr nicht betrieben wurde?
`letzterBetrieb` ist der letzte Betriebstag (bei einem noch nie begonnenen Lokal ist die Frage nicht geregelt). Das Jahr wird als
zwölf Monate gerechnet (`Datum.plusMonate`, Lesart); ob das Ende auf einen Werktag rückt, ist offen. -/
def kenntnisnahmeErloschen (letzterBetrieb stichtag : Datum) : Option Wertung :=
  if ab2023 stichtag && zeitfolge letzterBetrieb stichtag then
    some (Wertung.nicht (bisFristende (Datum.plusMonate letzterBetrieb 12) stichtag))
  else none

/-- Grenze: letzter Betrieb am 2. März 2026: am 2. März 2027 noch nicht erloschen, am 3. März 2027 erloschen. -/
theorem kenntnisnahme_jahr_grenze :
    kenntnisnahmeErloschen ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    kenntnisnahmeErloschen ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .ja := by decide +kernel

/-- § 7 Abs 3, 3a, 3b, 3c, § 11 Abs 2, § 13 Abs 6 und § 17 Abs 2: Darf das Lokal in dieser Form betrieben werden? `erloschen` ist
das Ergebnis von `kenntnisnahmeErloschen` (Abs 3b letzter Satz). Vollstreckbare Untersagung, Schließung, fehlende Kenntnisnahme,
nicht fristgerecht erfüllter Auftrag und Betrieb in noch nicht zur Kenntnis genommener geänderter Form ergeben `nein`; sonst
müssen die Kenntnisnahme fortbestehen und die Verordnung nach § 6 Abs 3 eingehalten sein. Die Voraussetzungen einer Untersagung
oder Schließung sind nicht geprüft. -/
def darfBetreiben (b : Betriebslage) (erloschen : Wertung) : Wertung :=
  if !b.kenntnisnahmeRechtskraeftig || b.stilllegungOhneNeueKenntnisnahme || b.wechselOhneNeueKenntnisnahme || b.untersagt
      || b.geschlossen || b.auftragNichtErfuellt || b.geaendertOhneKenntnisnahme then .nein
  else Wertung.und (Wertung.nicht erloschen) (Wertung.nicht b.verordnungsverstoss)

/-- Ohne rechtskräftige Kenntnisnahme wird nie betrieben, gleich was sonst gilt. -/
theorem ohne_kenntnisnahme_kein_betrieb (b : Betriebslage) (e : Wertung) (h : b.kenntnisnahmeRechtskraeftig = false) :
    darfBetreiben b e = .nein := by
  simp [darfBetreiben, h]

example : darfBetreiben beispielBetriebslage .nein = .ja ∧ darfBetreiben beispielBetriebslage .ja = .nein ∧
    darfBetreiben beispielBetriebslage .offen = .offen ∧
    darfBetreiben { beispielBetriebslage with wechselOhneNeueKenntnisnahme := true } .nein = .nein ∧
    darfBetreiben { beispielBetriebslage with stilllegungOhneNeueKenntnisnahme := true } .nein = .nein ∧
    darfBetreiben { beispielBetriebslage with untersagt := true } .nein = .nein ∧
    darfBetreiben { beispielBetriebslage with geschlossen := true } .nein = .nein ∧
    darfBetreiben { beispielBetriebslage with auftragNichtErfuellt := true } .nein = .nein ∧
    darfBetreiben { beispielBetriebslage with kenntnisnahmeRechtskraeftig := false } .nein = .nein ∧
    darfBetreiben { beispielBetriebslage with geaendertOhneKenntnisnahme := true } .nein = .nein ∧
    darfBetreiben { beispielBetriebslage with verordnungsverstoss := .ja } .nein = .nein ∧
    darfBetreiben { beispielBetriebslage with verordnungsverstoss := .offen } .nein = .offen := by decide

/-- § 7 Abs 2 lit b: Ist eine Stilllegung anzuzeigen („mehr als drei Monate andauernde“, beabsichtigt oder schon erfolgt)?
Eingaben: erster und letzter Tag der Stilllegung. Verglichen wird der letzte Tag mit dem Tag, der nach `Datum.plusMonate` drei Monate
nach dem ersten liegt: später `ja`, früher `nein`, genau dieser Tag `offen` (die Zählweise ist nicht geregelt). -/
def stilllegungAnzeigepflichtig (beginn ende : Datum) : Option Wertung :=
  if ab2023 ende && zeitfolge beginn ende then
    let drei := Datum.plusMonate beginn 3
    some (if Datum.lt drei ende then .ja else if Datum.lt ende drei then .nein else .offen)
  else none

/-- Stilllegung ab 1. März 2026: bis 31. Mai nicht anzeigepflichtig, am 1. Juni offen, ab 2. Juni anzeigepflichtig. -/
theorem stilllegung_drei_monate :
    stilllegungAnzeigepflichtig ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ = some .nein ∧
    stilllegungAnzeigepflichtig ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = some .offen ∧
    stilllegungAnzeigepflichtig ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some .ja := by decide +kernel

/-! ## Persönliche Voraussetzungen der Betreiber (§ 8) -/

/-- § 8 Abs 3: Was gegen die Zuverlässigkeit feststeht. -/
structure Vorbelastung where
  /-- lit a: einschlägige gerichtliche Verurteilung, noch nicht getilgt. -/
  verurteilt : Bool
  /-- lit b: Zahl der rechtskräftig bestraften, noch nicht getilgten schwerwiegenden Verstöße (Gewerbe-, Sozialversicherungs-,
  Sicherheitspolizei-, Fremden- oder Prostitutionsrecht). -/
  bestraft : Nat
  /-- lit c: Zahl der begangenen schwerwiegenden Verstöße gegen die zum Gesetz zu beachtenden Vorschriften und Schutzinteressen. -/
  begangen : Nat
  /-- Letzter Satz: besondere Erschwernisgründe bei der Tatbegehung (Wertung). -/
  erschwernis : Wertung
  /-- lit d: Konkurs mangels Masse nicht eröffnet und Einsichtszeitraum der Insolvenzdatei nicht abgelaufen. -/
  konkursMangelsMasse : Bool

/-- Keine Vorbelastung. -/
def beispielUnbelastet : Vorbelastung :=
  { verurteilt := false, bestraft := 0, begangen := 0, erschwernis := .nein, konkursMangelsMasse := false }

/-- § 8 Abs 3: Ist die Zuverlässigkeit ausgeschlossen? Die lit a und d sowie mindestens zwei Verstöße nach lit b oder c schließen sie
aus (`ja`); ein einzelner Verstoß nur bei besonderen Erschwernisgründen (letzter Satz). Sonst ist `offen`: Der Katalog ist mit
„insbesondere“ eingeleitet, er sagt nicht, dass jemand sonst zuverlässig ist. -/
def unzuverlaessig (v : Vorbelastung) : Wertung :=
  if v.verurteilt || v.konkursMangelsMasse || 2 ≤ v.bestraft || 2 ≤ v.begangen then .ja
  else if v.bestraft = 1 || v.begangen = 1 then Wertung.oder v.erschwernis .offen
  else .offen

/-- Ein Verstoß mit besonderen Erschwernisgründen schließt aus; ohne sie ist über die Aufzählung nichts entschieden. -/
theorem ein_verstoss_mit_erschwernis :
    unzuverlaessig { beispielUnbelastet with bestraft := 1, erschwernis := .ja } = .ja ∧
    unzuverlaessig { beispielUnbelastet with bestraft := 1 } = .offen ∧
    unzuverlaessig { beispielUnbelastet with begangen := 1, erschwernis := .ja } = .ja ∧
    unzuverlaessig { beispielUnbelastet with begangen := 1, erschwernis := .offen } = .offen ∧
    unzuverlaessig { beispielUnbelastet with bestraft := 2 } = .ja ∧
    unzuverlaessig { beispielUnbelastet with begangen := 2 } = .ja ∧
    unzuverlaessig { beispielUnbelastet with verurteilt := true } = .ja ∧
    unzuverlaessig { beispielUnbelastet with konkursMangelsMasse := true } = .ja ∧
    unzuverlaessig beispielUnbelastet = .offen := by decide

/-- § 8 Abs 1 lit a bis d: die Voraussetzungen einer natürlichen Person. -/
structure NatuerlichePerson where
  eigenberechtigt : Bool
  /-- lit b: Staatsangehörigkeit oder Aufenthaltstitel im Sinn der lit b. -/
  staatsangehoerigkeit : Bool
  /-- lit c: Zustelladresse im Inland oder benannte bevollmächtigte Person. -/
  zustelladresse : Bool
  /-- lit d: Beratungsgespräch vor Übernahme der Funktion. -/
  beratungsgespraech : Bool
  vorbelastung : Vorbelastung
  /-- § 8 Abs 3 Satz 1: die Zuverlässigkeit nach dem übrigen bisherigen Verhalten (Wertung). -/
  zuverlaessig : Wertung

/-- § 8 Abs 1 und 3: Erfüllt die Person die persönlichen Voraussetzungen? Ein fehlendes Merkmal ergibt `nein`. Steht ein Fall des Abs 3 fest, `nein`;
sonst entscheidet die Wertung zur Zuverlässigkeit nach Satz 1, bei einem einzelnen Verstoß mit noch offenen Erschwernisgründen
höchstens `offen`. -/
def natuerlicheGeeignet (p : NatuerlichePerson) : Wertung :=
  Wertung.und (Wertung.ofBool (p.eigenberechtigt && p.staatsangehoerigkeit && p.zustelladresse && p.beratungsgespraech))
    (if unzuverlaessig p.vorbelastung = .ja then .nein
     else if p.vorbelastung.bestraft = 1 || p.vorbelastung.begangen = 1 then
       Wertung.und p.zuverlaessig (Wertung.nicht p.vorbelastung.erschwernis)
     else p.zuverlaessig)

/-- Eine Person, die alle Merkmale hat, unbelastet ist und als zuverlässig gilt. -/
def beispielPerson : NatuerlichePerson :=
  { eigenberechtigt := true, staatsangehoerigkeit := true, zustelladresse := true, beratungsgespraech := true,
    vorbelastung := beispielUnbelastet, zuverlaessig := .ja }

example : natuerlicheGeeignet beispielPerson = .ja ∧
    natuerlicheGeeignet { beispielPerson with zuverlaessig := .offen } = .offen ∧
    natuerlicheGeeignet { beispielPerson with beratungsgespraech := false } = .nein ∧
    natuerlicheGeeignet { beispielPerson with vorbelastung := { beispielUnbelastet with verurteilt := true } } = .nein ∧
    natuerlicheGeeignet { beispielPerson with vorbelastung := { beispielUnbelastet with bestraft := 1 } } = .ja ∧
    natuerlicheGeeignet { beispielPerson with
      vorbelastung := { beispielUnbelastet with bestraft := 1, erschwernis := .offen } } = .offen := by
  decide

/-- § 8 Abs 2 lit c, Abs 4 Satz 1 und 3, Abs 5: Kann diese Person als betriebliche Geschäftsführerin oder Geschäftsführer
bestellt werden? Nur juristische Personen und Personengesellschaften bestellen, und nicht dieselbe Person wie ein anderer
Rechtsträger. Die Person muss die Voraussetzungen des Abs 1 erfüllen (`natuerlicheGeeignet`), der Bestellung und der
Anordnungsbefugnis nachweislich zugestimmt haben (`zugestimmt`), sich im Betrieb entsprechend betätigen können und eine
selbstverantwortliche Anordnungsbefugnis besitzen (beides Wertungen). -/
def bestellungZulaessig (juristischeOderGesellschaft schonVonAndererBestellt : Bool) (person : NatuerlichePerson)
    (zugestimmt : Bool) (kannSichBetaetigen anordnungsbefugnis : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (juristischeOderGesellschaft && !schonVonAndererBestellt && zugestimmt))
    (Wertung.und (natuerlicheGeeignet person) (Wertung.und kannSichBetaetigen anordnungsbefugnis))

example : bestellungZulaessig true false beispielPerson true .ja .ja = .ja ∧
    bestellungZulaessig false false beispielPerson true .ja .ja = .nein ∧
    bestellungZulaessig true true beispielPerson true .ja .ja = .nein ∧
    bestellungZulaessig true false beispielPerson false .ja .ja = .nein ∧
    bestellungZulaessig true false { beispielPerson with eigenberechtigt := false } true .ja .ja = .nein ∧
    bestellungZulaessig true false beispielPerson true .nein .ja = .nein ∧
    bestellungZulaessig true false beispielPerson true .ja .offen = .offen := by decide

/-! ## Kontaktverbot für Freier (§ 16) -/

/-- Wo ein Kontakt stattfindet. -/
inductive Ort16 where
  /-- Telefon, E-Mail oder sonstige Kommunikationsmedien (Satz 2). -/
  | medium
  /-- Außerhalb von geschlossenen Räumen; `erlaubterBereich` sagt, ob die Straßenprostitution nach § 9 dort erlaubt ist. -/
  | strasse (erlaubterBereich : Wertung)
  /-- In einem Prostitutionslokal; `unzulaessigAC`: sein Betrieb ist nach § 6 Abs 1 lit a oder c unzulässig. -/
  | lokal (unzulaessigAC : Bool)
  /-- Ein geschlossener Raum, der kein Prostitutionslokal ist (etwa die Räume des Kunden, § 6 Abs 2). -/
  | andererRaum

/-- § 16: Ist die Kontaktaufnahme des Freiers verboten? Über Telefon und E-Mail nein; auf der Straße außerhalb der erlaubten
Bereiche ja; in einem Lokal, dessen Betrieb nach lit a oder c unzulässig ist, ja; in einem anderen Lokal oder geschlossenen Raum `offen`
(Wortlautfrage im Dateikopf). `none`: Stichtag vor dem 1. Juni 2023. -/
def kontaktVerboten (stichtag : Datum) : Ort16 → Option Wertung
  | o => if ab2023 stichtag then some (match o with
      | .medium => .nein
      | .strasse e => Wertung.nicht e
      | .lokal u => if u then .ja else .offen
      | .andererRaum => .offen) else none

/-- Am Beispiel. -/
theorem kontakt_orte :
    kontaktVerboten ⟨2026, 1, 1⟩ .medium = some .nein ∧ kontaktVerboten ⟨2026, 1, 1⟩ (.strasse .nein) = some .ja ∧
    kontaktVerboten ⟨2026, 1, 1⟩ (.strasse .ja) = some .nein ∧ kontaktVerboten ⟨2026, 1, 1⟩ (.strasse .offen) = some .offen ∧
    kontaktVerboten ⟨2026, 1, 1⟩ (.lokal true) = some .ja ∧ kontaktVerboten ⟨2026, 1, 1⟩ (.lokal false) = some .offen ∧
    kontaktVerboten ⟨2026, 1, 1⟩ .andererRaum = some .offen ∧
    kontaktVerboten ⟨2023, 5, 31⟩ .medium = none := by decide

/-! ## Adressaten der Strafe nach § 17 Abs 2 -/

/-- § 17 Abs 2 mit VwGH Ro 2015/03/0036: Höchstgeldstrafe in Euro (7.000, im Wiederholungsfall 10.000). Obwohl Abs 2 alle
Verantwortlichen nennt, richtet er sich nur an die Betreiber des Lokals; für andere Verantwortliche ist dieser Tatbestand nicht
gegeben (`none`, keine Aussage über andere Tatbestände). -/
def abs2Hoechststrafe (betreibt wiederholt : Bool) : Option Nat :=
  if betreibt then some (if wiederholt then 10000 else 7000) else none

example : abs2Hoechststrafe true false = some 7000 ∧ abs2Hoechststrafe true true = some 10000 ∧
    abs2Hoechststrafe false false = none := by decide

/-! ## Sicherstellung und Daten (§ 15 Abs 3, § 19 Abs 4) -/

/-- § 15 Abs 3: Sichergestellte Sachen sind verfallen, wenn sie innerhalb von sechs Monaten ab Entfall des Sicherstellungszwecks
nicht ausgefolgt werden können, weil keine berechtigte Person bekannt wurde. Die Eingabe fragt, ob innerhalb dieser Frist eine bekannt
wurde; wird sie erst danach bekannt, bleibt es beim Verfall. `none`: vor dem 1. Juni 2023 oder unmögliche
Zeitfolge. Die sechs Monate sind `Datum.plusMonate` (Zählweise als Lesart), ob das Ende auf einen Werktag rückt, ist offen. -/
def verfallen (zweckEntfallen stichtag : Datum) (innerhalbDerFristBekannt : Bool) : Option Wertung :=
  if ab2023 stichtag && zeitfolge zweckEntfallen stichtag then
    if innerhalbDerFristBekannt then some .nein
    else some (Wertung.nicht (bisFristende (Datum.plusMonate zweckEntfallen 6) stichtag))
  else none

/-- Zweck entfällt am 2. März 2026: am 2. September noch nicht verfallen, am 3. September schon; mit innerhalb der Frist bekannter
berechtigter Person nie. -/
theorem verfall_sechs_monate :
    verfallen ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ false = some .nein ∧
    verfallen ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ false = some .ja ∧
    verfallen ⟨2026, 3, 2⟩ ⟨2027, 9, 3⟩ true = some .nein := by decide +kernel

/-- § 15 Abs 3 letzter Satz: Der Erlös ist dem Eigentümer auf Verlangen binnen drei Jahren nach Eintritt des Verfalls auszufolgen.
`verlangen` ist der Tag, an dem er verlangt wird. -/
def erloesVerlangenRechtzeitig (verfall verlangen : Datum) : Option Wertung :=
  if ab2023 verfall && zeitfolge verfall verlangen then
    some (bisFristende (Datum.plusMonate verfall 36) verlangen)
  else none

/-- Verfall am 3. September 2026: Verlangen am 3. September 2029 rechtzeitig, am 6. September 2029 nicht mehr. -/
theorem erloes_drei_jahre :
    erloesVerlangenRechtzeitig ⟨2026, 9, 3⟩ ⟨2029, 9, 3⟩ = some .ja ∧
    erloesVerlangenRechtzeitig ⟨2026, 9, 3⟩ ⟨2029, 9, 6⟩ = some .nein := by decide +kernel

/-- § 19 Abs 4 letzter Satz: Spätestens ein Jahr nach der Sperre des Zugriffs sind die Daten auch physisch zu löschen. `ja`: die
Löschung ist am Stichtag überfällig. -/
def loeschungUeberfaellig (sperre stichtag : Datum) : Option Wertung :=
  if ab2023 stichtag && zeitfolge sperre stichtag then
    some (Wertung.nicht (bisFristende (Datum.plusMonate sperre 12) stichtag))
  else none

/-- Sperre am 2. März 2026: am 2. März 2027 noch nicht überfällig, am 3. März 2027 überfällig. -/
theorem loeschung_ein_jahr :
    loeschungUeberfaellig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    loeschungUeberfaellig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .ja := by decide +kernel

end AustrianLawLean.WrProstG.Betrieb
