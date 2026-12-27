import AustrianLawLean.EuWO.Waehlerverzeichnis

/-!
# Nationalratswahl: Wählerverzeichnis, Einsicht, Berichtigung und Beschwerde (§§ 24 bis 37 NRWO 1992)

Fassung: RIS, geltende Fassungen am 27. Dezember 2026 (Nationalrats-Wahlordnung 1992, Gesetzesnummer 10001199): § 24
(`NOR40250823`), § 25 (`NOR40250824`), § 26 (`NOR40250825`), § 27 (`NOR40250826`), § 28 (`NOR40188340`), § 31 (`NOR40250828`), § 29
(`NOR40271264`), § 30 (`NOR40250827`), § 32 (`NOR40152564`), § 33 (`NOR40250829`), § 36 (`NOR40250832`), § 37
(`NOR12013934`), § 123 (`NOR40137000`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Wahlausschließung nach
§ 22 steht in `NRWO.Ausschluss`.

§ 25 Abs 1 NRWO 1992: „(1) Am einundzwanzigsten Tag nach dem Stichtag ist das Wählerverzeichnis in einem allgemein
zugänglichen Amtsraum durch einen Zeitraum von zehn Tagen zur öffentlichen Einsicht aufzulegen. In Gemeinden, in denen
Kundmachungen gemäß § 26 angeschlagen werden, kann der Einsichtszeitraum auf eine Woche verkürzt werden. In diesen Fällen
beginnt der Einsichtszeitraum am vierundzwanzigsten Tag nach dem Stichtag.“

§ 27 Abs 5 NRWO 1992: „Frühestens am dreiundvierzigsten, spätestens am vierunddreißigsten Tag vor dem Wahltag haben die
Gemeinden auf Antrag des zustellungsbevollmächtigten Vertreters eines veröffentlichten Landeswahlvorschlags des
Landwahlkreises, dem die Gemeinde angehört, oder auf Antrag einer vom zustellungsbevollmächtigten Vertreter
bevollmächtigten Person“ die Daten auszufolgen.

§ 28 Abs 1 NRWO 1992: „(1) Innerhalb des Einsichtszeitraums kann jeder Staatsbürger unter Angabe seines Namens und der
Wohnadresse gegen das Wählerverzeichnis bei der zur Entgegennahme von Berichtigungsanträgen bezeichneten Amtsstelle (§ 25
Abs. 2) schriftlich oder mündlich Berichtigungsanträge stellen.“

§ 32 NRWO 1992: „(1) Gegen die Entscheidung gemäß § 30 Abs. 1 können der Antragsteller sowie der von der Entscheidung
Betroffene binnen zwei Tagen nach Zustellung der Entscheidung bei der Gemeinde schriftlich eine Beschwerde einbringen. Die
Gemeinde hat den Beschwerdegegner von der eingebrachten Beschwerde unverzüglich mit dem Hinweis zu verständigen, dass es ihm
freisteht, innerhalb von zwei Tagen nach der an ihn ergangenen Verständigung in den Beschwerdeakt Einsicht und zu den
vorgebrachten Beschwerdegründen Stellung zu nehmen.“ „(2) Über die Beschwerde hat binnen vier Tagen nach ihrem Einlangen bei
der Gemeinde das Bundesverwaltungsgericht zu entscheiden.“

§ 36 Abs 1 NRWO 1992: „(1) An der Wahl nehmen nur Wahlberechtigte teil, deren Namen im abgeschlossenen Wählerverzeichnis
enthalten sind.“

§ 37 NRWO 1992: „(1) Jeder Wahlberechtigte übt sein Wahlrecht grundsätzlich an dem Ort (Gemeinde, Wahlsprengel) aus, in
dessen Wählerverzeichnis er eingetragen ist.“ „(2) Wahlberechtigte, die im Besitz einer Wahlkarte sind, können ihr
Wahlrecht auch außerhalb dieses Ortes ausüben.“

§ 123 NRWO 1992: „(1) Der Beginn und Lauf einer in diesem Bundesgesetz vorgesehenen Frist wird durch Sonntage oder
gesetzliche Feiertage nicht behindert. Das gleiche gilt für Samstage und den Karfreitag.“ „(2) Die Tage des Postlaufes
werden in die Frist eingerechnet.“

## Geltungsbeginn

Die §§ 24, 25, 26, 27, 30 und 33 wurden mit dem Wahlrechtsänderungsgesetz 2023 geändert (§ 129 Abs 14); `einsichtszeitraum`,
`datenAusfolgung`, `einsichtZulaessig`, `aenderungZulaessig`, `wahlbeobachterEinsicht` und `nachtragAusfolgung` geben für Stichtage bzw. Wahltage vor dem 1. Jänner 2024 `none`. Die §§ 28 und 32 gelten in der
heutigen Fassung seit früher (§ 129 Abs 11 und 6); ihre Funktionen und die übrigen sind Rechenschritte ohne Datumsgrenze.
§ 29 ist in der Fassung ab 1. September 2025 wiedergegeben; was davor galt, ist nicht verglichen.

## Lesarten

* Die §§ 25, 26, 29, 30 und 35 sind, soweit hier gerechnet, in den Worten der §§ 13, 14, 17, 18 und 23 EuWO gefasst; die
  Funktionen des Moduls `EuWO.Waehlerverzeichnis` werden übernommen, mit denselben Lesarten (erster Tag zählt mit, § 123
  verschiebt kein Ende, bei schriftlichen Eingaben zählt das Einlangen).
* § 27 Abs 2 Satz 2 („50%“): Halbierung in Cent, ein halber Cent wird abgerundet.
* § 33: Eine Entscheidung am ersten Tag des Einsichtszeitraums gilt als zu Beginn noch offen.
* § 37: Die Ausübung außerhalb des Eintragungsortes setzt eine Wahlkarte voraus; `ortZulaessig` entscheidet nur den Ort.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 beim VfGH (`NRWO §25`: 0 Treffer; `§28`, `§30`, `§32`: je 1).

* VfGH WIV1/2016, 15. Oktober 2016, zur Bundespräsidentenwahl (dort gelten die §§ 28 bis 32 NRWO über § 5 BPräsWG): die §§ 28 bis 32 geben dem Antragsteller Parteistellung, auch wenn er von der
  Entscheidung nicht selbst betroffen ist (`beschwerdeZulaessig`):
  `ECLI:AT:VFGH:2016:WIV1.2016`: »bereits im Berichtigungsverfahren der Wählerverzeichnisse eine Antrags- und Beschwerdelegitimation und somit Parteistellung eingeräumt«
* VfGH WI-2/96, 28. Juni 1996 (`ECLI:AT:VFGH:1996:WI2.1996`), zur Nationalratswahl 1995: Die Zulassung einer Person zur Wahl
  an einem Ort, in dessen Wählerverzeichnis sie nicht eingetragen war, machte das Wahlverfahren rechtswidrig (§ 36 Abs 1,
  § 37; `ortZulaessig`).

## Befunde

* Kurzer und langer Einsichtszeitraum enden beide am 30. Tag nach dem Stichtag (`EuWO.Waehlerverzeichnis.ende_gleich`).
* Die Beschwerdefrist ist bei der Nationalratswahl zwei Tage, bei der Europawahl vier: Wer am dritten Tag nach Zustellung
  Beschwerde einbringt, ist bei der Nationalratswahl zu spät (`beschwerde_kuerzer_als_europawahl`).

## Nicht modelliert

* Die Anlegung der Verzeichnisse und ihre technische Form (§ 23), der Abschluss (§ 34).
* § 7 AVG (Befangenheit) bei der Entscheidung (§ 30 Abs 1) und das Verwaltungsstrafverfahren (VStG).
* @nicht-modelliert 10001199/p24/abs3: Streichung bei mehrfacher Eintragung und Verständigung, „unverzüglich“.
* @nicht-modelliert 10001199/p25/abs1/satz4: In Wien mindestens eine Auflegungsstelle je Gemeindebezirk; Organisation.
* @nicht-modelliert 10001199/p25/abs2/satz1: Pflicht des Bürgermeisters zur ortsüblichen Kundmachung der Auflegung.
* @nicht-modelliert 10001199/p25/abs2/satz3: Bedacht auf Zeiten außerhalb der Arbeitszeit, ohne messbare Grenze.
* @nicht-modelliert 10001199/p26/abs1/satz2: QR-Code auf der Kundmachung.
* @nicht-modelliert 10001199/p26/abs2: Andere Gemeinden „können“ anschlagen (Ermessen); Eingabe `angeschlagen`.
* @nicht-modelliert 10001199/p27/abs1/satz2: Pflicht des Empfängers, die Betroffenen zu informieren.
* @nicht-modelliert 10001199/p27/abs2/satz3: Restliche Kosten beim Bezug; keine Frist und kein Betrag über Satz 2 hinaus.
* @nicht-modelliert 10001199/p27/abs5/satz2: Pflicht des Empfängers der Daten, die Betroffenen zu informieren.
* @nicht-modelliert 10001199/p27/abs5/satz3: „Die Abs. 1 bis 4 bleiben unberührt“ (Verweis).
* @nicht-modelliert 10001199/p35/abs1/satz2: Getrennter Ausweis der im Ausland lebenden Wahlberechtigten.
* @nicht-modelliert 10001199/p27/abs4: Ausdrucke ‚können‘ mit Hilfe des ZeWaeR hergestellt werden; keine Rechtsfolge.
* @nicht-modelliert 10001199/p36/abs4: Datenimport aus einer Schnittstelle ‚können‘; keine Rechtsfolge.
* @nicht-modelliert 10001199/p123/abs1/satz3: Vorsorge der Behörden für den Empfang an Wochenenden und Feiertagen;
  Organisationspflicht ohne Tatbestand.
* @nicht-modelliert 10001199/p28/abs3: Form, Belege und Begründung; mangelhaft belegte Anträge sind entgegenzunehmen.
* @nicht-modelliert 10001199/p29/abs2: Geheimhaltung der Antragsteller.
* @nicht-modelliert 10001199/p30/abs2: Mitteilung der Entscheidung „unverzüglich“.
* @nicht-modelliert 10001199/p32/abs3: Verweis auf §§ 28 Abs 2 bis 4, 30 Abs 2 und 31.
* @nicht-modelliert 10001199/p36/abs3: Amtliche Wahlinformation, „schnellstmöglich“, ohne Frist in Tagen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 24 bis 37 NRWO 1992: Wählerverzeichnis | `beschwerde_kuerzer_als_europawahl`, `nrwo_datenAusfolgung_grenzen`

namespace AustrianLawLean.NRWO.Waehlerverzeichnis

open AustrianLawLean.EuWO.Waehlerverzeichnis (Zeitraum innerhalb)

/-- Inkrafttreten der Fassungen des Wahlrechtsänderungsgesetzes 2023 (§ 129 Abs 14): 1. Jänner 2024, als Tageszahl. -/
def inkrafttreten : Nat := AVG.Fristen.tagNr 2024 1 1

/-- § 24 Abs 1: eingetragen wird am Ort des Hauptwohnsitzes am Stichtag, 24.00 Uhr; wer im Ausland lebt, nach den Angaben
    in der Wählerevidenz.
    @key 10001199/p24/abs1 -/
def eintragungsort (hauptwohnsitzImInland : Option String) (angabeEvidenz : String) : String :=
  EuWO.Waehlerverzeichnis.eintragungsort hauptwohnsitzImInland angabeEvidenz

/-- § 24 Abs 2: „nur einmal eingetragen“: die Eintragungen einer Person nach dieser Regel.
    @key 10001199/p24/abs2 -/
def eintragungZulaessig (orte : List String) : Bool := orte.length ≤ 1

example : eintragungsort (some "Graz") "Wien" = "Graz" ∧ eintragungZulaessig ["Graz"] = true ∧
    eintragungZulaessig ["Graz", "Wien"] = false := by decide

/-- § 25 Abs 1 und § 26: der Einsichtszeitraum (kurz nur, wenn angeschlagen wird), `none` für Stichtage vor 2024.
    @key 10001199/p25/abs1/satz1
    @key 10001199/p25/abs1/satz2
    @key 10001199/p25/abs1/satz3 -/
def einsichtszeitraum (stichtag : Nat) (angeschlagen verkuerzt : Bool) : Option Zeitraum :=
  EuWO.Waehlerverzeichnis.einsichtszeitraum stichtag angeschlagen verkuerzt

/-- § 26 Abs 1: Pflicht zum Anschlag in Gemeinden mit mehr als 10 000 Einwohnern.
    @key 10001199/p26/abs1/satz1 -/
def kundmachungPflicht (einwohner : Nat) : Bool := EuWO.Waehlerverzeichnis.kundmachungPflicht einwohner

/-- § 25 Abs 2: an Werktagen mindestens vier Stunden Einsicht (`frei`: Samstag, Sonntag, Feiertag).
    @key 10001199/p25/abs2/satz2
    @key 10001199/p25/abs2/satz4 -/
def stundenZulaessig (frei : Bool) (minuten : Nat) : Bool := EuWO.Waehlerverzeichnis.stundenZulaessig frei minuten

/-- Grenzen des § 26 Abs 1 und des § 25 Abs 2. -/
theorem kundmachung_und_stunden_grenzen :
    kundmachungPflicht 10000 = false ∧ kundmachungPflicht 10001 = true ∧
    stundenZulaessig false 239 = false ∧ stundenZulaessig false 240 = true ∧ stundenZulaessig true 0 = true := by decide

example : einsichtszeitraum (AVG.Fristen.tagNr 2024 7 10) true false =
    some ⟨AVG.Fristen.tagNr 2024 7 31, AVG.Fristen.tagNr 2024 8 9⟩ := by decide

/-! ## Ausdrucke (§ 27) -/

/-- § 27 Abs 1 und 2: Antrag auf Ausdrucke spätestens zwei Tage vor der Auflegung (`beginn`: erster Auflegungstag).
    @key 10001199/p27/abs2/satz1 -/
def antragAusdruckRechtzeitig (beginn tag : Nat) : Bool := EuWO.Waehlerverzeichnis.antragAusdruckRechtzeitig beginn tag

/-- § 27 Abs 2 Satz 2: 50 % der beiläufigen Herstellungskosten bei Antrag, in Cent.
    @key 10001199/p27/abs2/satz2 -/
def anzahlung (beilaeufigeKosten : Nat) : Nat := EuWO.Waehlerverzeichnis.anzahlung beilaeufigeKosten

/-- § 27 Abs 1: die Ausfolgung an die Partei, spätestens am ersten Auflegungstag, auf rechtzeitigen Antrag. Berechtigt sind
    die im Nationalrat vertretenen und die Parteien, die sich an der Wahlbewerbung beteiligen wollen. Der Zweck (§ 1 Abs 2
    PartG 2012, Statistik) und der Ersatz der Kosten sind nicht geprüft.
    @key 10001199/p27/abs1/satz1 -/
def ausdruckAusfolgung (imNationalrat willKandidieren : Bool) (beginn antrag ausfolgung : Nat) : Bool :=
  (imNationalrat || willKandidieren) && antragAusdruckRechtzeitig beginn antrag && ausfolgung ≤ beginn

/-- § 27 Abs 5: die verarbeitbaren Daten frühestens am 43., spätestens am 34. Tag vor dem Wahltag, auf Antrag des
    Vertreters eines veröffentlichten Landeswahlvorschlags des Landeswahlkreises oder seiner Bevollmächtigten.
    `none` für Wahltage vor 2024. Kostenersatz und Zweck sind nicht geprüft.
    @key 10001199/p27/abs5/satz1 -/
def datenAusfolgung (wahltag tag : Nat) (vertreterOderBevollmaechtigt : Bool) : Option Bool :=
  if wahltag < inkrafttreten then none
  else some (vertreterOderBevollmaechtigt && tag + 34 ≤ wahltag && wahltag ≤ tag + 43)

/-- Beide Grenzen des § 27 Abs 5, für jeden Wahltag ab 2024. -/
theorem nrwo_datenAusfolgung_grenzen (w : Nat) (h : inkrafttreten ≤ w) (h43 : 44 ≤ w) :
    datenAusfolgung w (w - 43) true = some true ∧ datenAusfolgung w (w - 44) true = some false ∧
    datenAusfolgung w (w - 34) true = some true ∧ datenAusfolgung w (w - 33) true = some false ∧
    datenAusfolgung w (w - 40) false = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [datenAusfolgung, h'] <;> omega

example : datenAusfolgung (AVG.Fristen.tagNr 2024 9 29) (AVG.Fristen.tagNr 2024 8 17) true = some true ∧
    datenAusfolgung (AVG.Fristen.tagNr 2019 9 29) 0 true = none ∧ ausdruckAusfolgung false true 100 98 100 = true ∧
    ausdruckAusfolgung false false 100 98 100 = false ∧ ausdruckAusfolgung true false 100 99 100 = false ∧
    ausdruckAusfolgung true false 100 98 101 = false ∧ anzahlung 10001 = 5000 := by decide

/-! ## Berichtigung, Einwendungen, Entscheidung, Beschwerde (§§ 28 bis 30, 32, 33) -/

/-- § 28 Abs 1 und 2: rechtzeitig und befugt ist der Berichtigungsantrag eines Staatsbürgers mit Namen und Wohnadresse, der
    innerhalb des Einsichtszeitraums bei der Amtsstelle einlangt. Er muss nicht die eigene Person betreffen.
    @key 10001199/p28/abs1
    @key 10001199/p28/abs2 -/
def berichtigungZulaessig (z : Zeitraum) (einlangen : Nat) (staatsbuerger nameUndAdresse : Bool) : Bool :=
  staatsbuerger && nameUndAdresse && z.beginn ≤ einlangen && einlangen ≤ z.ende

/-- Grenzen des Einsichtszeitraums, für jeden Zeitraum mit `beginn ≤ ende` und `0 < beginn`. -/
theorem nrwo_berichtigung_grenzen (z : Zeitraum) (h : z.beginn ≤ z.ende) (hb : 0 < z.beginn) :
    berichtigungZulaessig z z.beginn true true = true ∧ berichtigungZulaessig z z.ende true true = true ∧
    berichtigungZulaessig z (z.beginn - 1) true true = false ∧
    berichtigungZulaessig z (z.ende + 1) true true = false ∧
    berichtigungZulaessig z z.ende false true = false ∧ berichtigungZulaessig z z.ende true false = false := by
  refine ⟨?_, ?_, ?_, ?_, rfl, rfl⟩ <;> simp [berichtigungZulaessig] <;> omega

example : berichtigungZulaessig ⟨10, 19⟩ 19 true true = true ∧ berichtigungZulaessig ⟨10, 19⟩ 20 true true = false := by
  decide

/-- § 28 Abs 4: offensichtlich mutwillige Anträge: höchstens 218 Euro, Ersatzfreiheitsstrafe höchstens zwei Wochen.
    @key 10001199/p28/abs4 -/
def mutwillenStrafeImRahmen (cent ersatzTage : Nat) : Bool := EuWO.Waehlerverzeichnis.strafeImRahmen cent ersatzTage

/-- § 29 Abs 1: Verständigung der zur Streichung Beantragten innerhalb von 24 Stunden (Zeiten in Stunden).
    @key 10001199/p29/abs1/satz1 -/
def verstaendigungRechtzeitig (einlangenStunde verstaendigungStunde : Nat) : Bool :=
  EuWO.Waehlerverzeichnis.verstaendigungRechtzeitig einlangenStunde verstaendigungStunde

/-- § 29 Abs 1 Satz 2: Einwendungen binnen vier Tagen nach Zustellung der Verständigung.
    @key 10001199/p29/abs1/satz2 -/
def einwendungRechtzeitig (zustellung tag : Nat) : Bool := EuWO.Waehlerverzeichnis.einwendungRechtzeitig zustellung tag

/-- § 30 Abs 1: Entscheidung binnen sechs Tagen nach Ende des Einsichtszeitraums.
    @key 10001199/p30/abs1 -/
def entscheidungRechtzeitig (z : Zeitraum) (tag : Nat) : Bool := EuWO.Waehlerverzeichnis.entscheidungRechtzeitig z tag

/-- § 32 Abs 1: Beschwerde des Antragstellers oder Betroffenen, „schriftlich“, „binnen zwei Tagen“ nach Zustellung der
    Entscheidung (`tag`: Einlangen bei der Gemeinde).
    @key 10001199/p32/abs1/satz1 -/
def beschwerdeZulaessig (antragstellerOderBetroffener schriftlich : Bool) (zustellung tag : Nat) : Bool :=
  antragstellerOderBetroffener && schriftlich && innerhalb zustellung 2 tag

/-- § 32 Abs 1 Satz 2: der Beschwerdegegner kann innerhalb von zwei Tagen nach der Verständigung Stellung nehmen.
    @key 10001199/p32/abs1/satz2 -/
def stellungnahmeRechtzeitig (verstaendigung tag : Nat) : Bool := innerhalb verstaendigung 2 tag

/-- § 32 Abs 2: Das Bundesverwaltungsgericht entscheidet binnen vier Tagen nach Einlangen bei der Gemeinde.
    @key 10001199/p32/abs2 -/
def bvwgRechtzeitig (einlangenGemeinde tag : Nat) : Bool := tag ≤ einlangenGemeinde + 4

/-- Grenze jeder Frist in Tagen beidseitig: der letzte Tag noch, der nächste nicht mehr. -/
theorem nrwo_fristen_grenzen (t : Nat) :
    einwendungRechtzeitig t (t + 4) = true ∧ einwendungRechtzeitig t (t + 5) = false ∧
    beschwerdeZulaessig true true t (t + 2) = true ∧ beschwerdeZulaessig true true t (t + 3) = false ∧
    beschwerdeZulaessig false true t t = false ∧ beschwerdeZulaessig true false t t = false ∧
    stellungnahmeRechtzeitig t (t + 2) = true ∧ stellungnahmeRechtzeitig t (t + 3) = false ∧
    bvwgRechtzeitig t (t + 4) = true ∧ bvwgRechtzeitig t (t + 5) = false ∧
    verstaendigungRechtzeitig t (t + 24) = true ∧ verstaendigungRechtzeitig t (t + 25) = false := by
  refine ⟨?_, ?_, ?_, ?_, rfl, rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [einwendungRechtzeitig, EuWO.Waehlerverzeichnis.einwendungRechtzeitig, beschwerdeZulaessig, innerhalb,
      stellungnahmeRechtzeitig, bvwgRechtzeitig, verstaendigungRechtzeitig,
      EuWO.Waehlerverzeichnis.verstaendigungRechtzeitig] <;>
    omega

example : beschwerdeZulaessig true true 5 7 = true ∧ stellungnahmeRechtzeitig 5 4 = false ∧
    entscheidungRechtzeitig ⟨10, 19⟩ 25 = true ∧ entscheidungRechtzeitig ⟨10, 19⟩ 26 = false ∧
    mutwillenStrafeImRahmen 21800 14 = true ∧ mutwillenStrafeImRahmen 21801 14 = false := by decide

/-- Für jeden Zustelltag: Eine schriftliche Beschwerde am dritten oder vierten Tag danach ist bei der Europawahl
    rechtzeitig, bei der Nationalratswahl verspätet. -/
theorem beschwerde_kuerzer_als_europawahl (z d : Nat) (h : d = 3 ∨ d = 4) :
    EuWO.Waehlerverzeichnis.beschwerdeZulaessig true true z (z + d) = true ∧
    beschwerdeZulaessig true true z (z + d) = false := by
  rcases h with rfl | rfl <;>
    simp [EuWO.Waehlerverzeichnis.beschwerdeZulaessig, beschwerdeZulaessig, innerhalb]

example : beschwerdeZulaessig true true 200 203 = false := (beschwerde_kuerzer_als_europawahl 200 3 (Or.inl rfl)).2

/-- § 33: die §§ 28 bis 32 gelten auch für die bei Beginn des Einsichtszeitraums noch nicht entschiedenen Anträge und
    Beschwerden gegen die Wählerevidenz (`none`: noch offen).
    @key 10001199/p33 -/
def nach28bis32 (beginn : Nat) (entschieden : Option Nat) : Bool :=
  EuWO.Waehlerverzeichnis.nach16bis20 beginn entschieden

example : nach28bis32 10 none = true ∧ nach28bis32 10 (some 9) = false ∧ nach28bis32 10 (some 10) = true := by decide

/-- § 31 Abs 2: Hat der Antrag eines Wahlberechtigten nach § 3 Abs 1 WEviG „noch vor Ablauf des Einsichtszeitraums“ zur
    Eintragung in die Wählerevidenz geführt, ist er auch im Wählerverzeichnis zu erfassen. `eintragung`: Tag der Eintragung
    in die Evidenz. `none`: Aus § 31 Abs 2 folgt nichts.
    @key 10001199/p31/abs2 -/
def ausEvidenzZuErfassen (z : Zeitraum) (antragWahlberechtigter : Bool) (eintragung : Nat) : Option Bool :=
  if antragWahlberechtigter && eintragung ≤ z.ende then some true else none

example : ausEvidenzZuErfassen ⟨10, 19⟩ true 19 = some true ∧ ausEvidenzZuErfassen ⟨10, 19⟩ true 20 = none ∧
    ausEvidenzZuErfassen ⟨10, 19⟩ false 15 = none := by decide

/-! ## Einsicht, Änderungen, Nachträge, Richtigstellung (§§ 25 Abs 3 bis 5, 27 Abs 3, 31 Abs 1) -/

/-- § 25 Abs 3: „Innerhalb des Einsichtszeitraums kann jedermann“ Einsicht nehmen; im Internet nur prüfen, ob er selbst
    eingetragen ist, nach Identifizierung mit qualifizierter elektronischer Signatur. An Samstagen, Sonntagen und
    Feiertagen (`frei`) kann die Einsicht am Amt unterbleiben (Abs 2): `none`. `none` auch für Stichtage vor 2024.
    @key 10001199/p25/abs3 -/
def einsichtZulaessig (stichtag : Nat) (z : Zeitraum) (tag : Nat) (frei imInternet signatur eigeneEintragung : Bool) :
    Option Bool :=
  if stichtag < inkrafttreten then none
  else if !(z.beginn ≤ tag && tag ≤ z.ende) then some false
  else if imInternet then some (signatur && eigeneEintragung)
  else if frei then none else some true

/-- Wodurch ein Wählerverzeichnis geändert werden soll. -/
inductive Aenderungsgrund where
  | berichtigungOderBeschwerde
  | streichungMehrfach
  | offenkundigeUnrichtigkeit
  | formgebrechen
  | sonstiger
  deriving DecidableEq, Repr

/-- § 25 Abs 4: „Vom ersten Tag der Auflegung an“ Änderungen nur im Berichtigungs- und Beschwerdeverfahren; ausgenommen
    Streichungen nach § 24 Abs 3, offenkundige Unrichtigkeiten und Formgebrechen. `none`: vor der Auflegung regelt Abs 4
    nichts (auch für Stichtage vor 2024).
    @key 10001199/p25/abs4 -/
def aenderungZulaessig (stichtag beginn tag : Nat) (grund : Aenderungsgrund) : Option Bool :=
  if stichtag < inkrafttreten || tag < beginn then none
  else some (grund != .sonstiger)

/-- § 25 Abs 5: Wahlbeobachtern ist „auch nach Ende des Einsichtszeitraumes zu den Amtsstunden“ Einsicht zu gewähren.
    `none`: bis zum Ende des Zeitraums sagt Abs 5 nichts Eigenes; danach `false` außerhalb der Amtsstunden.
    @key 10001199/p25/abs5 -/
def wahlbeobachterEinsicht (stichtag : Nat) (z : Zeitraum) (tag : Nat) (amtsstunden : Bool) : Option Bool :=
  if stichtag < inkrafttreten || tag ≤ z.ende then none else some amtsstunden

/-- § 27 Abs 3: Nachträge sind „unter denselben Voraussetzungen“ auszufolgen: berechtigte Partei, Antrag spätestens zwei
    Tage vor der Auflegung. Bis wann ein Nachtrag auszufolgen ist, sagt Abs 3 nicht.
    @key 10001199/p27/abs3 -/
def nachtragAusfolgung (stichtag : Nat) (imNationalrat willKandidieren : Bool) (beginn antrag : Nat) : Option Bool :=
  if stichtag < inkrafttreten then none
  else some ((imNationalrat || willKandidieren) && antragAusdruckRechtzeitig beginn antrag)

/-- § 31 Abs 1: Was bei der Richtigstellung zu tun ist. -/
structure Richtigstellung where
  /-- Richtigstellung „unter Anführung der Entscheidungsdaten“. -/
  durchzufuehren : Bool
  /-- Neu aufgenommene Person am Schluss, mit Hinweis an der ursprünglichen Stelle. -/
  nachtragAmSchlussMitHinweis : Bool
  deriving DecidableEq, Repr

/-- § 31 Abs 1: erst „nach Eintritt der Rechtskraft“; der Nachtrag am Schluss entfällt bei elektronisch erstellten und
    richtiggestellten Verzeichnissen.
    @key 10001199/p31/abs1 -/
def richtigstellung (erforderlich rechtskraeftig neueAufnahme elektronisch : Bool) : Richtigstellung :=
  let d := erforderlich && rechtskraeftig
  ⟨d, d && neueAufnahme && !elektronisch⟩

example : einsichtZulaessig inkrafttreten ⟨10, 19⟩ 19 false false false false = some true ∧
    einsichtZulaessig inkrafttreten ⟨10, 19⟩ 20 false false false false = some false ∧
    einsichtZulaessig inkrafttreten ⟨10, 19⟩ 15 true false false false = none ∧
    einsichtZulaessig inkrafttreten ⟨10, 19⟩ 15 true true true true = some true ∧
    einsichtZulaessig inkrafttreten ⟨10, 19⟩ 15 false true true false = some false ∧
    einsichtZulaessig 0 ⟨10, 19⟩ 15 false false false false = none ∧
    aenderungZulaessig inkrafttreten 10 10 .sonstiger = some false ∧
    aenderungZulaessig inkrafttreten 10 10 .formgebrechen = some true ∧
    aenderungZulaessig inkrafttreten 10 9 .sonstiger = none ∧
    wahlbeobachterEinsicht inkrafttreten ⟨10, 19⟩ 20 true = some true ∧
    wahlbeobachterEinsicht inkrafttreten ⟨10, 19⟩ 19 true = none ∧
    nachtragAusfolgung inkrafttreten false true 100 98 = some true ∧
    nachtragAusfolgung inkrafttreten false true 100 99 = some false ∧
    richtigstellung true true true false = ⟨true, true⟩ ∧ richtigstellung true true true true = ⟨true, false⟩ ∧
    richtigstellung true false true false = ⟨false, false⟩ := by decide

/-! ## Fristenlauf (§ 123) -/

/-- § 123 Abs 1 und 2: Das Ende der Beschwerdefrist rückt nicht vom Sonntag, Samstag oder Karfreitag weiter, und gezählt
    wird das Einlangen (der Postlauf läuft in der Frist). Zustellung Freitag, 16. August 2024 (Ende Sonntag), Donnerstag,
    15. August (Ende Samstag), und Mittwoch, 27. März (Ende Karfreitag): am Tag danach ist es zu spät.
    @key 10001199/p123/abs1/satz1
    @key 10001199/p123/abs1/satz2
    @key 10001199/p123/abs2 -/
theorem sonntag_hindert_nicht :
    AVG.Fristen.tagNr 2024 8 18 = AVG.Fristen.tagNr 2024 8 16 + 2 ∧
    beschwerdeZulaessig true true (AVG.Fristen.tagNr 2024 8 16) (AVG.Fristen.tagNr 2024 8 18) = true ∧
    beschwerdeZulaessig true true (AVG.Fristen.tagNr 2024 8 16) (AVG.Fristen.tagNr 2024 8 19) = false ∧
    beschwerdeZulaessig true true (AVG.Fristen.tagNr 2024 8 15) (AVG.Fristen.tagNr 2024 8 17) = true ∧
    beschwerdeZulaessig true true (AVG.Fristen.tagNr 2024 8 15) (AVG.Fristen.tagNr 2024 8 19) = false ∧
    beschwerdeZulaessig true true (AVG.Fristen.tagNr 2024 3 27) (AVG.Fristen.tagNr 2024 3 29) = true ∧
    beschwerdeZulaessig true true (AVG.Fristen.tagNr 2024 3 27) (AVG.Fristen.tagNr 2024 3 30) = false := by decide

/-! ## Berichte und Teilnahme (§§ 35 bis 37) -/

/-- § 35 Abs 1 und 2: der 20. Tag nach dem Stichtag und der zweite Tag vor dem Wahltag (dazu nach Abschluss der
    Verzeichnisse, Tag offen).
    @key 10001199/p35/abs1/satz1
    @key 10001199/p35/abs2 -/
def berichtTage (stichtag wahltag : Nat) : List Nat := EuWO.Waehlerverzeichnis.berichtTage stichtag wahltag

/-- § 36 Abs 1: die Voraussetzung des abgeschlossenen Verzeichnisses („nur“): notwendig, nicht hinreichend.
    @key 10001199/p36/abs1 -/
def imVerzeichnisErforderlich (imVerzeichnis : Bool) : Bool := imVerzeichnis

/-- § 36 Abs 2: eine Stimme. `bereitsAbgegeben`: die Zahl der schon abgegebenen Stimmen.
    @key 10001199/p36/abs2 -/
def weitereStimme (bereitsAbgegeben : Nat) : Bool := bereitsAbgegeben == 0

/-- § 37: am Eintragungsort, mit Wahlkarte auch anderswo; Voraussetzung ist die Eintragung (§ 36 Abs 1).
    @key 10001199/p37/abs1
    @key 10001199/p37/abs2 -/
def ortZulaessig (imVerzeichnis : Bool) (eintragungsort wahlort : String) (wahlkarte : Bool) : Bool :=
  imVerzeichnisErforderlich imVerzeichnis && (wahlort == eintragungsort || wahlkarte)

/-- Für alle Orte: Ohne Wahlkarte nur am Eintragungsort, ohne Eintragung nirgends. -/
theorem ohne_wahlkarte_nur_am_ort (e w : String) (h : w ≠ e) :
    ortZulaessig true e w false = false ∧ ortZulaessig true e w true = true ∧ ortZulaessig true e e false = true ∧
    ortZulaessig false e e true = false := by
  simp [ortZulaessig, imVerzeichnisErforderlich, h]

example : ortZulaessig true "Reutte" "Innsbruck" false = false := (ohne_wahlkarte_nur_am_ort "Reutte" "Innsbruck" (by decide)).1
example : weitereStimme 0 = true ∧ weitereStimme 1 = false ∧ berichtTage 100 200 = [120, 198] := by decide

end AustrianLawLean.NRWO.Waehlerverzeichnis
