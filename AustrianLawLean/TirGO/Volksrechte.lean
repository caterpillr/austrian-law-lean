import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Tiroler Gemeindeordnung 2001: Volksbefragung, Gemeindeversammlung und Petitionen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeindeordnung 2001, Gesetzesnummer `20000101`, Fassung vom 26. Dezember 2026, CC BY 4.0.
Fassung: § 61 (`LTI40056179`), § 62 (`LTI40049776`), § 63 (`LTI40049777`), § 64 (`LTI40036463`), § 65 (`LTI40049778`), § 66 (`LTI40049779`),
§ 67 (`LTI40046610`).

Zitate (wörtlich, Auszüge):

* **§ 61 Abs 2 lit a und b:** „wenigstens ein Sechstel der Stimmberechtigten,“ oder „der Gemeinderat mit einer Mehrheit von
  zwei Dritteln der anwesenden Mitglieder“
* **§ 62 Abs 3 Satz 1:** „Ordnungsgemäße Anträge, die nicht bereits von einem Sechstel der Stimmberechtigten unter Eintragung
  ihres Namens, ihres Geburtsdatums und ihrer Adresse unterfertigt sind, sind vom Bürgermeister innerhalb von zwei Wochen nach
  der Einbringung unter Anführung des Wortlautes der gestellten Frage nach § 60 Abs. 8 kundzumachen.“
* **§ 63 Abs 2:** „Die Volksbefragung ist spätestens innerhalb von sieben Wochen nach der Ausschreibung an einem Sonntag
  durchzuführen.“
* **§ 67 Satz 3:** „Wird eine Petition von mindestens 10 v.H. der Stimmberechtigten unterstützt, so ist sie binnen drei Monaten
  nach dem Einlangen im Gemeindeamt im Gemeinderat zu behandeln.“

## Geltungsbeginn

§ 61 (`LTI40056179`) gilt ab 14. November 2026 und nennt als zusätzliche Ausnahme ‚sonstige individuelle behördliche
Entscheidungen‘; die Fassung davor (`LTI40017026`, ab 1. Juli 2001) nannte sie nicht. §§ 62, 63, 65 und 66 gelten in der
heutigen Fassung ab 1. Juli 2025 (die Fassungen davor nannten § 60 Abs 1 statt Abs 8 für die Kundmachung; die Fristen waren
gleich; § 62 wurde ab 1. Jänner 2024, § 63 ab 20. November 2021, § 66 ab 1. Juli 2023 verglichen). § 67 gilt ab 20. November
2021. Funktionen antworten für frühere Tage mit `none`.

## Rechtsprechung

Abfragen am 26. Dezember 2026 (RIS-API; Norm ‚Tir GemeindeO 2001‘ §§ 61 und 67, ‚GdO Tir 2001‘ § 62, VwGH und VfGH;
Suchworte ‚Volksbefragung Gemeindeordnung‘).

* **VfGH 25. 6. 2009, B2358/07** (ECLI:AT:VFGH:2009:B2358.2007): »zudem muss jenen Gemeindebürgern, welche die Durchführung
  einer Volksbefragung unterstützen, die konkrete Fragestellung bekannt sein.« Unterschriften auf einem Blatt ohne die Frage
  zählen nicht. **Rechtsprechungssatz** `b2358_07_ohne_frage_zaehlt_nicht`. Die Petition nach § 67 gibt keinen Anspruch auf
  eine bestimmte Anordnung.
* VfGH 28. 11. 2025, E800/2025 (Beschwerdebefugnis des Bürgermeisters): Verfahren, nicht modelliert.

Die Suche in den Entscheidungstexten des LVwG ergab zu § 61 drei Entscheidungen: LVwG-2024/14/1398-6 (24. 1. 2025) zur
Klarheit der Frage, LVwG-2024/14/3007-7 (10. 2. 2025) und LVwG-2014/28/2549-1 (1. 6. 2015) unter anderem zum
Bedeckungsvorschlag nach § 61 Abs 3. Das sind Wertungen, nicht modelliert. Keine entscheidet, ob vor dem 14. November 2026
eine individuelle behördliche Entscheidung Gegenstand sein konnte.

## Befunde

* Eine Volksbefragung über eine individuelle behördliche Entscheidung (außer Abgaben und Dienstverhältnisse) schließt der
  Wortlaut seit 14. November 2026 aus. Für die Zeit davor ist es `offen` (`einzelentscheidung_seit_november_2026`): Der alte
  Wortlaut nennt die Ausnahme nicht; laut Merkblatt für die Gemeinden Tirols 11/2026 (Amt der Tiroler Landesregierung) wird mit
  der Änderung LGBl. Nr. 92/2026 aber ‚klargestellt, dass individuelle behördliche Entscheidungen keiner Volksbefragung
  zugänglich sind‘.

## Lesarten

* „ein Sechstel“: `6 · n ≥ w`. „10 v.H.“: `10 · n ≥ w`.
* „innerhalb von sieben Wochen … an einem Sonntag“: der Befragungstag liegt nach der Ausschreibung, höchstens 49 Tage danach.
* „innerhalb von vier Wochen vom Tag der Kundmachung an“: bis zum 28. Tag danach.

## Nicht modelliert

* @nicht-modelliert p63/abs3/satz3: Stichtag ist der erste Tag der Kundmachung: Festlegung ohne Rechnung.
* @nicht-modelliert p63/abs3/satz2: Die Ausschreibung ist nach § 60 Abs 8 kundzumachen: Form der Kundmachung.
* Die COVID-19-Sondergesetze vom Frühjahr 2020 (Unterbrechung und Verlängerung von Fristen) sind nicht berücksichtigt: Für
  Fristen, die zwischen 16. März und 1. Mai 2020 laufen, gibt das Modell keine verlässliche Antwort.
* @nicht-modelliert p61/abs3: Fragestellung und Bedeckungsvorschlag: Wertung ohne Maß.
* @nicht-modelliert p62/abs1: Recht jedes Stimmberechtigten, einen Antrag einzubringen.
* @nicht-modelliert p63/abs3/satz1: Inhalt und Kundmachung der Ausschreibung.
* @nicht-modelliert p65/abs1: Gestaltung der Stimmzettel.
* @nicht-modelliert p65/abs4: Aufnahme in die Tagesordnung nach Kundmachung oder Überprüfung.
* @nicht-modelliert p64/abs1: Abstimmungsbehörden und sinngemäße Anwendung der TGWO 1994.
-/

-- Modultabelle: §§ 61 bis 63, 65 bis 67 TGO | `einzelentscheidung_seit_november_2026`

namespace AustrianLawLean.TirGO.Volksrechte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

def beginn61alt : Datum := ⟨2001, 7, 1⟩
def beginn61neu : Datum := ⟨2026, 11, 14⟩
def beginn62 : Datum := ⟨2024, 1, 1⟩
def beginn63 : Datum := ⟨2021, 11, 20⟩
def beginn65 : Datum := ⟨2020, 1, 1⟩
def beginn66 : Datum := ⟨2023, 7, 1⟩
def beginn67 : Datum := ⟨2021, 11, 20⟩

/-! ## § 61: Gegenstand und Verlangen -/

/-- § 61 Abs 1: eigener Wirkungsbereich, ohne Wahlen der Gemeindeorgane, Gemeindeabgaben, Begründung und Beendigung von
Dienst-, Arbeits- und Ausbildungsverhältnissen und, seit 14. November 2026, sonstige individuelle behördliche Entscheidungen.
Davor ist für solche Entscheidungen `offen`: Der Wortlaut nennt sie nicht, das Amt der Landesregierung nennt die Novelle aber
eine Klarstellung (Merkblatt für die Gemeinden Tirols 11/2026). `stichtag` ist der Tag, an dem die Befragung verlangt wird.
@key 20000101/p61/abs1 -/
def gegenstandZulaessig (eigenerBereich organwahl abgaben dienstverhaeltnis einzelentscheidung : Bool) (stichtag : Datum) :
    Option Wertung :=
  seit beginn61alt stichtag <|
    Wertung.und (Wertung.ofBool (eigenerBereich && !organwahl && !abgaben && !dienstverhaeltnis))
      (if !einzelentscheidung then .ja else if Datum.le beginn61neu stichtag then .nein else .offen)

theorem einzelentscheidung_seit_november_2026 :
    gegenstandZulaessig true false false false true ⟨2026, 11, 13⟩ = some .offen ∧
    gegenstandZulaessig true false false false true ⟨2026, 11, 14⟩ = some .nein := by decide +kernel

/-- Mindestens ein Sechstel der Stimmberechtigten. -/
def einSechstel (n w : Nat) : Wertung := pruefeZahl n w (decide (w ≤ 6 * n))

/-- § 61 Abs 2: durchzuführen, wenn ein Sechstel der Stimmberechtigten, der Gemeinderat mit zwei Dritteln der Anwesenden oder
der Bürgermeister im Fall des § 52 Abs 2 lit b es verlangt, und nur über einen zulässigen Gegenstand mit zulässiger Frage
(§ 61 Abs 1 und 3, § 62 Abs 2); `zulaessig` ist das Ergebnis dieser Prüfung, für den Gegenstand `gegenstandZulaessig`.
@key 20000101/p61/abs2 -/
def befragungDurchzufuehren (zulaessig : Wertung) (unterstuetzer w gemeinderatJa anwesend : Nat) (buergermeisterNach52 : Bool)
    (stichtag : Datum) : Option Wertung :=
  seit beginn61alt stichtag <| Wertung.und zulaessig <|
    Wertung.oder (einSechstel unterstuetzer w)
      (Wertung.oder
        (Wertung.und (pruefeZahl gemeinderatJa anwesend (decide (2 * anwesend ≤ 3 * gemeinderatJa)))
          (Wertung.ofBool (decide (0 < anwesend))))
        (Wertung.ofBool buergermeisterNach52))

/-! ## § 62: Einleitung -/

/-- Unterschriften, die für einen Antrag zählen: nur solche, bei denen die gestellte Frage bekannt war (VfGH B2358/07). Jede
Liste ist ein Paar aus der Zahl der Unterschriften und dem Merkmal, ob sie die Frage enthält. -/
def zaehlendeUnterschriften (listen : List (Nat × Bool)) : Nat := (listen.filterMap fun l => if l.2 then some l.1 else none).sum

/-- **Rechtsprechungssatz (VfGH 25. 6. 2009, B2358/07):** Eine Liste ohne die Frage bringt keine Unterstützung, auch wenn ein
Sechstel erst mit ihr erreicht wäre. Der Satz gibt die Definition von `zaehlendeUnterschriften` wieder (entfaltet). -/
theorem b2358_07_ohne_frage_zaehlt_nicht (n m : Nat) :
    zaehlendeUnterschriften [(n, true), (m, false)] = n := by
  simp [zaehlendeUnterschriften]

example : einSechstel (zaehlendeUnterschriften [(4, true), (96, false)]) 600 = .nein ∧
    einSechstel (4 + 96) 600 = .ja := by decide

/-- § 62 Abs 2: Unzulässige Anträge sind innerhalb von zwei Wochen mit Bescheid abzuweisen.
@key 20000101/p62/abs2 -/
def abweisungRechtzeitig (einbringung bescheid : Datum) : Option Wertung :=
  seit beginn62 einbringung (binnenTagen einbringung bescheid 14)

/-- § 62 Abs 3: Trägt nicht schon ein Sechstel den Antrag, ist er innerhalb von zwei Wochen kundzumachen.
@key 20000101/p62/abs3 -/
def kundmachungNoetig (unterstuetzer w : Nat) : Bool := einSechstel unterstuetzer w == .nein

def kundmachungRechtzeitig (einbringung kundmachung : Datum) : Option Wertung :=
  seit beginn62 einbringung (binnenTagen einbringung kundmachung 14)

/-- § 62 Abs 3 Satz 2: Unterstützung innerhalb von vier Wochen vom Tag der Kundmachung an. -/
def eintragungRechtzeitig (kundmachung eintragung : Datum) : Option Wertung :=
  seit beginn62 kundmachung (binnenTagen kundmachung eintragung 28)

/-- § 62 Abs 4: Ohne die nötige Unterstützung weist der Bürgermeister innerhalb einer Woche mit Bescheid ab.
@key 20000101/p62/abs4 -/
def abweisungNachAuflageRechtzeitig (auflageEnde bescheid : Datum) : Option Wertung :=
  seit beginn62 auflageEnde (binnenTagen auflageEnde bescheid 7)

/-! ## §§ 63 und 65: Ausschreibung und Ergebnis -/

/-- § 63 Abs 1: Ausschreibung innerhalb von drei Wochen (durch den Bürgermeister, im Fall der lit c durch den
Bürgermeister-Stellvertreter). Der Beginn der Frist ist im Gesetz nicht genannt; `ausloeser` ist der Tag, den der Aufrufer
annimmt.
@key 20000101/p63/abs1 -/
def ausschreibungRechtzeitig (ausloeser ausschreibung : Datum) : Option Wertung :=
  seit beginn63 ausloeser (binnenTagen ausloeser ausschreibung 21)

/-- § 63 Abs 2: Sonntag innerhalb von sieben Wochen nach der Ausschreibung.
@key 20000101/p63/abs2 -/
def befragungstagZulaessig (ausschreibung tag : Datum) : Option Wertung :=
  seit beginn63 ausschreibung <|
    Wertung.ofBool (tag.wochentag == 6 && Datum.lt ausschreibung tag && Datum.le tag (ausschreibung.plusTage 49))

/-- Ein Stimmzettel in einem Kuvert. -/
inductive Zettel where
  | ja
  | nein
  | unklar
  deriving DecidableEq

/-- § 65 Abs 2: Gezählt wird, was zweifelsfrei Ja oder Nein ergibt; lauten die gültigen Zettel eines Kuverts verschieden, sind
alle ungültig, lauten sie gleich, zählen sie als einer (`none` = ungültig).
@key 20000101/p65/abs2 -/
def kuvertStimme (zettel : List Zettel) : Option Zettel :=
  if zettel.contains .ja && zettel.contains .nein then none
  else if zettel.contains .ja then some .ja
  else if zettel.contains .nein then some .nein
  else none

/-- § 65 Abs 3 Satz 2: Überprüfungsantrag innerhalb der zweiwöchigen Kundmachung des Ergebnisses.
@key 20000101/p65/abs3 -/
def ueberpruefungsantragRechtzeitig (kundmachung antrag : Datum) : Option Wertung :=
  seit beginn65 kundmachung (binnenTagen kundmachung antrag 14)

/-! ## § 66: Gemeindeversammlung -/

/-- § 66 Abs 1: wenigstens einmal jährlich.
@key 20000101/p66/abs1 -/
def versammlungenGenuegen (anzahlVersammlungen : Nat) : Bool := decide (1 ≤ anzahlVersammlungen)

/-- § 66 Abs 2: Zeit und Ort mindestens zwei Wochen vorher kundzumachen.
@key 20000101/p66/abs2 -/
def versammlungKundgemachtRechtzeitig (versammlung kundmachung : Datum) : Option Wertung :=
  seit beginn66 kundmachung (vorDemTagRueckwaerts versammlung kundmachung 14)

/-! ## § 67: Petitionen -/

/-- § 67 Satz 2: Petitionen sind schriftlich beim Gemeindeamt einzubringen.
@key 20000101/p67/t1/satz1-2 -/
def petitionEingebracht (schriftlich beimGemeindeamt eigenerBereich : Bool) (stichtag : Datum) : Option Wertung :=
  seit beginn67 stichtag (Wertung.ofBool (schriftlich && beimGemeindeamt && eigenerBereich))

/-- § 67 Satz 3: Mit 10 % ist die Petition binnen drei Monaten im Gemeinderat zu behandeln.
@key 20000101/p67/t1/satz3 -/
def petitionQualifiziert (unterstuetzer w : Nat) : Wertung := pruefeZahl unterstuetzer w (decide (w ≤ 10 * unterstuetzer))

def petitionBehandlungRechtzeitig (einlangen sitzung : Datum) : Option Wertung :=
  seit beginn67 einlangen (binnenMonaten einlangen sitzung 3)

example : einSechstel 100 600 = .ja ∧ einSechstel 99 600 = .nein := by decide
example : befragungDurchzufuehren .ja 0 600 10 15 false ⟨2026, 12, 1⟩ = some .ja ∧
    befragungDurchzufuehren .ja 0 600 9 15 false ⟨2026, 12, 1⟩ = some .nein ∧
    befragungDurchzufuehren .ja 100 600 0 15 false ⟨2026, 12, 1⟩ = some .ja ∧
    befragungDurchzufuehren .nein 100 600 15 15 true ⟨2026, 12, 1⟩ = some .nein ∧
    befragungDurchzufuehren .offen 100 600 0 15 false ⟨2026, 12, 1⟩ = some .offen ∧
    befragungDurchzufuehren .ja 0 600 0 15 true ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
example : abweisungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ = some .ja ∧
    abweisungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ = some .nein := by decide +kernel
example : kundmachungNoetig 99 600 = true ∧ kundmachungNoetig 100 600 = false := by decide
example : kundmachungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ = some .ja := by decide +kernel
example : eintragungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 29⟩ = some .ja ∧
    eintragungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ = some .nein := by decide +kernel
example : abweisungNachAuflageRechtzeitig ⟨2026, 9, 29⟩ ⟨2026, 10, 6⟩ = some .ja ∧
    abweisungNachAuflageRechtzeitig ⟨2026, 9, 29⟩ ⟨2026, 10, 7⟩ = some .nein := by decide +kernel
example : ausschreibungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 22⟩ = some .ja ∧
    ausschreibungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 23⟩ = some .nein := by decide +kernel
example : befragungstagZulaessig ⟨2026, 9, 6⟩ ⟨2026, 10, 25⟩ = some .ja ∧
    befragungstagZulaessig ⟨2026, 9, 6⟩ ⟨2026, 11, 1⟩ = some .nein ∧
    befragungstagZulaessig ⟨2026, 9, 6⟩ ⟨2026, 10, 24⟩ = some .nein := by decide +kernel
example : kuvertStimme [.ja, .ja, .unklar] = some .ja ∧ kuvertStimme [.nein] = some .nein ∧
    kuvertStimme [.ja, .nein] = none ∧ kuvertStimme [.unklar] = none ∧ kuvertStimme [] = none := by decide
example : ueberpruefungsantragRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 16⟩ = some .ja ∧
    ueberpruefungsantragRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 17⟩ = some .nein := by decide +kernel
example : versammlungenGenuegen 1 = true ∧ versammlungenGenuegen 0 = false := by decide
example : versammlungKundgemachtRechtzeitig ⟨2026, 10, 15⟩ ⟨2026, 9, 30⟩ = some .ja ∧
    versammlungKundgemachtRechtzeitig ⟨2026, 10, 15⟩ ⟨2026, 10, 5⟩ = some .nein := by decide +kernel
example : petitionEingebracht true true true ⟨2026, 12, 1⟩ = some .ja ∧
    petitionEingebracht false true true ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : petitionQualifiziert 60 600 = .ja ∧ petitionQualifiziert 59 600 = .nein := by decide
example : petitionBehandlungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = some .ja ∧
    petitionBehandlungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ = some .nein := by decide +kernel

/-! ## § 64: Berichtigungsverfahren -/

/-- § 64 Abs 2: Beschwerde an das Landesverwaltungsgericht bis 17.00 Uhr des dritten Tages nach der Zustellung der
Entscheidung; `minute` ist die Uhrzeit des Einbringens in Minuten seit Mitternacht. Fällt der dritte Tag auf einen freien Tag,
kann die Frist bis zum nächsten Werktag laufen (§ 33 Abs 2 AVG, wie bei `binnenTagen`): Nach 17 Uhr ist am dritten Tag dann
`offen`, am verschobenen letzten Tag `nein`.
@key 20000101/p64/abs2 -/
def beschwerdeRechtzeitig (zustellung einbringung : Datum) (minute : Nat) : Wertung :=
  let w := binnenTagen zustellung einbringung 3
  let spaeterZuSpaet := binnenTagen zustellung einbringung.folgetag 3 == .nein
  if 1020 < minute then
    if einbringung = zustellung.plusTage 3 then (if spaeterZuSpaet then .nein else .offen)
    else if w == .offen && spaeterZuSpaet then .nein else w
  else w

/-- Werktag als dritter Tag (Freitag, 4. September 2026): 17.00 Uhr genügt, 17.01 nicht. -/
example : beschwerdeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 4⟩ 1020 = .ja ∧ beschwerdeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 4⟩ 1021 = .nein ∧
    beschwerdeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 7⟩ 600 = .nein := by decide +kernel

/-- Samstag als dritter Tag (5. September 2026): am Samstagabend offen, am Montag nach 17 Uhr zu spät. -/
example : beschwerdeRechtzeitig ⟨2026, 9, 2⟩ ⟨2026, 9, 5⟩ 1021 = .offen ∧ beschwerdeRechtzeitig ⟨2026, 9, 2⟩ ⟨2026, 9, 7⟩ 600 = .offen ∧
    beschwerdeRechtzeitig ⟨2026, 9, 2⟩ ⟨2026, 9, 7⟩ 1021 = .nein := by decide +kernel

end AustrianLawLean.TirGO.Volksrechte
