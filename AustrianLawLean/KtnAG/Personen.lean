import AustrianLawLean.KtnAG.Geltung

/-!
# Kärntner Aufzugsgesetz (K-AG): Wärter, Betreuungsunternehmen, Aufzugsbuch und Aufzugsprüfer (§§ 8, 11 bis 15)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Landesrecht, K-AG (Gesetzesnummer 20000019), Fassung vom 28. Dezember 2026, CC BY 4.0: § 8 (`LKT40009165`, gültig ab
1. Jänner 2014), § 11 (`LKT40006524`), § 12 (`LKT40006525`), § 13 (`LKT40006526`), § 14 (`LKT40006527`, alle ab 1. Juli 2011),
§ 15 (`LKT40015690`, ab 1. Juni 2021).

Zitate (wörtlich):
* **§ 11 Abs 2:** „Der Betreiber hat für die Durchführung der Betriebskontrollen und für die Befreiung von Personen für jede überwachungsbedürftige Hebeanlage einen mit dieser überwachungsbedürftigen Hebeanlage vertrauten Hebeanlagenwärter zu bestellen oder ein Betreuungsunternehmen zu beauftragen und dies im Aufzugsbuch (Anlagenbuch) zu vermerken.“
* **§ 12 Abs 4:** „Hebeanlagenwärter, die sich als unzuverlässig oder als geistig oder körperlich nicht geeignet erwiesen haben, hat die Behörde aus dem Aufzugsbuch (Anlagenbuch) zu streichen, das Zeugnis zu entziehen und die Tätigkeit zu untersagen.“
* **§ 13 Abs 1 lit a:** „Die überwachungsbedürftige Hebeanlage muss an ein Leitsystem für Fernnotrufe (Fernüberwachungssystem, technische Überwachungszentrale) angeschlossen sein.“
* **§ 15 Abs 5:** „Der Aufzugsprüfer darf von Unternehmen, die sich mit dem Bau oder der Instandhaltung von überwachungsbedürftigen Hebeanlagen befassen, nicht wirtschaftlich abhängig sein.“

## Annahmen und Lesarten

1. **§ 12 Abs 4.** Die Streichung des Wärters nennt nur ‚unzuverlässig‘ und ‚geistig oder körperlich nicht geeignet‘, nicht die
   fachliche Eignung, obwohl § 12 Abs 1 sie für die Bestellung verlangt. Das Modell folgt dem Wortlaut.
2. **§ 15 Abs 2 lit a.** Z 1 nennt Master- oder Diplomstudium nur an einer Technischen Universität; ein Fachhochschulstudium fällt
   unter Z 2 (24 Monate, auch mit Master; Lesart, weil ein Master ein Bachelorstudium voraussetzt).
3. **§ 15 Abs 2 lit b.** Ob die Praxis ‚in einem zeitlichen Zusammenhang mit der Ausbildung‘ steht, ist eine Wertung.
4. **§ 15 Abs 3.** Vom Nachweis nach lit b ‚kann‘ abgesehen werden, wenn die Praxis anders erbracht, gleichwertig und belegt ist:
   Liegt alles vor, sagt das Modell `offen` (Ermessen), fehlt etwas, `nein`.
5. **§ 15 Abs 10 lit e.** ‚länger als zwei Jahre‘: Genau zwei Jahre nach der letzten Ausübung ist die Frist noch nicht
   überschritten; ein Ende an einem freien Tag wird nicht verschoben (bloßer Zeitablauf).
6. **Anwendungsbereich** nach § 1 ist vorausgesetzt.
7. **Übergang.** Verfahren, die beim Inkrafttreten des LGBl. Nr. 48/2021 anhängig waren, laufen nach bisherigem Recht weiter
   (Art VI Abs 2); die Funktionen zu § 15 beantworten solche Verfahren nicht.

## Geltungsbeginn

§§ 8 (Fassung ab 1. Jänner 2014), 11 bis 14 (ab 1. Juli 2011): Das Modell rechnet ab dem 1. Jänner 2014. § 15 ab 1. Juni 2021;
in der Fassung vom 1. Jänner 2014 verlangte er Erfahrung mit ‚der betroffenen Hebeanlagengruppe(n)‘, weshalb `bestellbar`, `giltAlsBestellt` und
`zuWiderrufen` vor diesem Tag `offen` oder `none` sagen. Aufzugsprüfer und Aufzugswärter nach früherem Recht gelten weiter
(§ 18 Abs 3; Art II Abs 3 LGBl. Nr. 47/2011).

## Rechtsprechung

Abfragen im RIS am 28. Dezember 2026. Im Normfeld bei VwGH und LVwG unter ‚K-AG‘, ‚K-AG 2000‘, ‚AufzugsG Krnt‘ und ‚Aufzugsgesetz Krnt‘:
0 Treffer; welche Schreibweise das RIS führt, ist damit nicht belegt. Mit Suchworten: LVwG ‚K-AG‘ 27 Treffer, keiner nennt im Normenfeld
dieses Gesetz; VwGH ‚K-AG‘ 76 und VfGH ‚K-AG‘ 2 sowie ‚Aufzugsprüfer‘ 1 Treffer (nur Trefferlisten, nicht Text für Text gelesen). Eine
Entscheidung zu den hier modellierten Paragraphen ist darunter nicht bekannt.

## Spannungen

Keine bekannt.

## Befunde

* Ein Wärter, der fachlich nicht geeignet ist, aber zuverlässig und gesund, wird nach § 12 Abs 4 nicht gestrichen
  (`fachliche_eignung_kein_streichungsgrund`, ausgewiesen).
* Ohne Anschluss an ein Leitsystem für Fernnotrufe darf kein Betreuungsunternehmen beauftragt werden
  (`ohne_fernueberwachung_kein_unternehmen`, ausgewiesen).

## Nicht modelliert

* § 12 Abs 3 (Inhalt des Zeugnisses), § 13 Abs 2 (Anforderungen an das Leitsystem nach § 14 Abs 2 HBV 2009).
* § 15 Abs 4 (Anerkennung nach dem K-BQAG), Abs 6 (Verzeichnis), Abs 9 (Verzeichnis des Prüfers).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 7, 11 Abs 2, 12 bis 15 K-AG (Wärter, Betreuungsunternehmen, Eintragungen, Bestellung und Widerruf der Aufzugsprüfer) | `abhaengig_nie_bestellbar`, `praxis_sinkt`

namespace AustrianLawLean.KtnAG.Personen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn des gemeinsamen Rechnungszeitraums. -/
def fassungAb : Datum := ⟨2014, 1, 1⟩

/-- Inkrafttreten der heutigen Fassung des § 15 (LGBl. Nr. 48/2021). -/
def prueferAb : Datum := ⟨2021, 6, 1⟩

/-! ## Betreuung (§ 11 Abs 2 und § 8 Abs 7) -/

/-- § 11 Abs 2: Für jede Anlage ist ein mit ihr vertrauter Wärter zu bestellen oder ein Betreuungsunternehmen zu beauftragen.
    `privat`: Treppenschrägaufzug in einem nicht allgemein zugänglichen Bereich; § 11 Abs 2 gilt für ihn nach § 1 Abs 4 nicht, die
    Frage stellt sich dann nicht (`none`). -/
def betreuungSichergestellt (stichtag : Datum) (privat vertrauterWaerter unternehmenBeauftragt : Bool) : Option Bool :=
  if stichtag.lt fassungAb || (privat && (stichtag.lt Geltung.fassungAb || !Geltung.giltPrivatemTreppenlift .p11abs2)) then none
  else some (vertrauterWaerter || unternehmenBeauftragt)

/-- § 8 Abs 7 Satz 2: Der Aufzugsprüfer zeigt der Behörde an, wenn weder Wärter noch Unternehmen bestellt ist. Beim privaten
    Treppenschrägaufzug (`privat`) gilt § 8 nach § 1 Abs 4 nicht: keine Anzeige. -/
def prueferAnzeige (stichtag : Datum) (privat waerterBestellt unternehmenBestellt : Bool) : Option Bool :=
  if stichtag.lt fassungAb || (privat && stichtag.lt Geltung.fassungAb) then none
  else some (!(privat && !Geltung.giltPrivatemTreppenlift .p8) && !waerterBestellt && !unternehmenBestellt)

/-! ## Wärter (§ 12 Abs 2 und 4) -/

/-- § 12 Abs 2 Satz 3 und Abs 4: Steht die Eintragung der Tätigkeit nicht entgegen? Erst nach der Eintragung durch den Prüfer
    und nicht mehr nach der Streichung. Die Voraussetzungen der Bestellung (§ 12 Abs 1: Alter, Eignung, Verlässlichkeit) prüft
    `KtnAG.Betrieb.waerterBestellbar`. `altbestellt`: nach früherem Recht bestellt; er gilt als Wärter (§ 18 Abs 3; Art II Abs 3
    LGBl. Nr. 47/2011). Ob er ohne Eintragung tätig sein darf, sagt der Wortlaut nicht (`none`). -/
def waerterDarfTaetigSein (stichtag : Datum) (altbestellt eingetragen gestrichen : Bool) : Option Bool :=
  if stichtag.lt fassungAb || (altbestellt && !eingetragen && !gestrichen) then none
  else some (eingetragen && !gestrichen)

/-- § 12 Abs 4: Streichung, Entzug des Zeugnisses und Untersagung der Tätigkeit, wenn sich der Wärter als unzuverlässig oder als
    geistig oder körperlich nicht geeignet erwiesen hat. Die fachliche Eignung nennt Abs 4 nicht; die Funktion beantwortet nur
    die Streichung nach Abs 4. -/
def waerterZuStreichen (stichtag : Datum) (unzuverlaessig koerperlichOderGeistigUngeeignet _fachlichUngeeignet : Bool) :
    Option Bool :=
  if stichtag.lt fassungAb then none else some (unzuverlaessig || koerperlichOderGeistigUngeeignet)

/-! ## Betreuungsunternehmen (§ 13) -/

/-- § 13 Abs 1: darf der Betreiber das Unternehmen beauftragen? Schriftlich, mit Anschluss an ein Leitsystem für Fernnotrufe
    (lit a; Lesart: ein Leitsystem, das nach § 13 Abs 2 den Voraussetzungen des § 14 Abs 2 HBV 2009 entspricht, sonst ist
    `fernueberwachung` falsch), Eignung des Unternehmens (lit b, Wertung) und Ausfertigung des Vertrags im Aufzugsbuch (lit c). `untersagt`: die
    Behörde hat die Tätigkeit nach § 13 Abs 3 untersagt. -/
def unternehmenBeauftragbar (stichtag : Datum) (schriftlich fernueberwachung : Bool) (geeignet : Wertung)
    (vertragImBuch untersagt : Bool) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (Wertung.ofBool (schriftlich && fernueberwachung && vertragImBuch && !untersagt)).und geeignet

/-- § 13 Abs 3: Untersagung der Tätigkeit eines als unzuverlässig erwiesenen Unternehmens. -/
def unternehmenZuUntersagen (stichtag : Datum) (unzuverlaessig : Wertung) : Wertung :=
  if stichtag.lt fassungAb then .offen else unzuverlaessig

/-! ## Aufzugsbuch (§ 14 Abs 2) -/

/-- Wer in das Aufzugsbuch schreibt. -/
inductive Person where
  | aufzugspruefer
  | behoerde
  /-- Das Unternehmen, das die Mängel behoben hat. -/
  | ausfuehrendesUnternehmen
  | betreiber
  | waerter
  | betreuungsunternehmen
  deriving DecidableEq, Repr

/-- Die Art der Eintragung. -/
inductive Eintragung where
  /-- § 9 Abs 1: Bestätigung der Mängelbehebung. -/
  | behebungsbestaetigung
  /-- § 11 Abs 2: Vermerk über Wärter oder Betreuungsunternehmen. -/
  | betreuungsvermerk
  /-- § 8 Abs 4: Unterschrift zur Kenntnisnahme des Befundes. -/
  | kenntnisnahme
  /-- Alle übrigen Eintragungen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 14 Abs 2 letzter Satz: Eintragungen macht nur der Prüfer oder die Behörde; abgesehen von der Bestätigung nach § 9 Abs 1
    (ausführendes Unternehmen) und dem Vermerk nach § 11 Abs 2 (Betreiber, Lesart: er ist zur Bestellung verpflichtet). Die
    Unterschrift zur Kenntnisnahme nach § 8 Abs 4 leisten Wärter oder Betreuungsunternehmen. -/
def darfEintragen (stichtag : Datum) (p : Person) (e : Eintragung) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (p = .aufzugspruefer || p = .behoerde || (e = .behebungsbestaetigung && p = .ausfuehrendesUnternehmen)
    || (e = .betreuungsvermerk && p = .betreiber)
    || (e = .kenntnisnahme && (p = .waerter || p = .betreuungsunternehmen)))

/-! ## Aufzugsprüfer (§ 15) -/

/-- § 15 Abs 2 lit a: die Ausbildung. -/
inductive Ausbildung where
  /-- Z 1: Master- oder Diplomstudium an einer Technischen Universität. -/
  | masterTechnischeUniversitaet
  /-- Z 2: Bachelorstudium an einer Technischen Universität oder Studium an einer Fachhochschule. -/
  | bachelorOderFachhochschule
  /-- Z 3: Höhere Technische Lehranstalt. -/
  | htl
  deriving DecidableEq, Repr

/-- § 15 Abs 2 lit a: „zumindest“ so viele Monate praktische Erfahrung. -/
def praxisMonate : Ausbildung → Nat
  | .masterTechnischeUniversitaet => 18
  | .bachelorOderFachhochschule => 24
  | .htl => 36

/-- § 15 Abs 2 lit b Z 1 bis 3: wo die Erfahrung erworben wurde. -/
inductive Praxisart where
  /-- Z 1: im Aufzugsbau mit den genannten Tätigkeiten. -/
  | aufzugsbau
  /-- Z 2: Prüfung unter Leitung eines Aufzugsprüfers oder Mentors. -/
  | pruefungUnterLeitung
  /-- Z 3: bei einer Benannten Stelle. -/
  | benannteStelle
  /-- keine der drei. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Antrag auf Bestellung. -/
structure Bewerbung where
  /-- § 15 Abs 1: „unter Nachweis ihrer besonderen Befähigung“; Abs 2 nennt nur, was dafür mindestens nötig ist. -/
  besondereBefaehigung : Wertung
  ausbildung : Ausbildung
  /-- § 15 Abs 2 lit a Z 1 bis 3: Elektrotechnik, Maschinenbau oder eine vergleichbare Richtung. -/
  richtungPasst : Wertung
  praxisDauerMonate : Nat
  praxisart : Praxisart
  /-- § 15 Abs 2 lit b Satz 1: zeitlicher Zusammenhang mit der Ausbildung. -/
  zusammenhang : Wertung
  /-- § 15 Abs 3: anders erbrachte, gleichwertige und belegte Praxis. -/
  andersNachgewiesen : Bool
  schriftlich : Bool
  verlaesslich : Wertung
  /-- § 15 Abs 5 Satz 1: wirtschaftliche Abhängigkeit von Bau- oder Instandhaltungsunternehmen. -/
  wirtschaftlichAbhaengig : Bool

/-- § 15 Abs 2 lit b und Abs 3: Nachweis der Praxis in Art und Zusammenhang. Der zeitliche Zusammenhang muss auch beim anderen
    Nachweis bestehen (Lesart); ob von den Nachweisen abgesehen wird, ist Ermessen. -/
def praxisNachgewiesen (b : Bewerbung) : Wertung :=
  b.zusammenhang.und
    (if b.praxisart != .andere then .ja else if b.andersNachgewiesen then .offen else .nein)

/-- § 15 Abs 1, 2, 3 und 5: Ist die Person zu bestellen? Sie „hat“ bestellt zu werden, wenn alles vorliegt. -/
def bestellbar (stichtag : Datum) (b : Bewerbung) : Wertung :=
  if stichtag.lt prueferAb then .offen
  else ((Wertung.ofBool (b.schriftlich && !b.wirtschaftlichAbhaengig
      && decide (praxisMonate b.ausbildung ≤ b.praxisDauerMonate))).und b.richtungPasst).und
      (((praxisNachgewiesen b).und b.verlaesslich).und b.besondereBefaehigung)

/-- § 15 Abs 5 Satz 2: Die Bestellung nach Bundes- oder anderem Landesrecht gilt als Bestellung nach diesem Gesetz. -/
def giltAlsBestellt (stichtag : Datum) (bestelltNachKaernten bestelltAnderswo : Bool) : Option Bool :=
  if stichtag.lt prueferAb then none else some (bestelltNachKaernten || bestelltAnderswo)

/-- § 15 Abs 10 lit a bis f: die Gründe des Widerrufs. -/
structure Widerrufslage where
  /-- lit a: wiederholter Pflichtverstoß. -/
  wiederholterVerstoss : Bool
  /-- lit b: er verlangt es. -/
  eigenesVerlangen : Bool
  /-- lit c: eine Voraussetzung liegt nicht mehr vor. -/
  voraussetzungWeggefallen : Bool
  /-- lit d: Befugnis zurückgelegt. -/
  zurueckgelegt : Bool
  /-- lit e: Tag der letzten Ausübung. -/
  zuletztAusgeuebt : Datum
  /-- lit f: nicht genügend sachkundig. -/
  nichtSachkundig : Bool

/-- § 15 Abs 10: Hat die Landesregierung am Tag `stichtag` die Bestellung zu widerrufen? -/
def zuWiderrufen (stichtag : Datum) (l : Widerrufslage) : Option Bool :=
  if stichtag.lt prueferAb then none
  else some (l.wiederholterVerstoss || l.eigenesVerlangen || l.voraussetzungWeggefallen || l.zurueckgelegt
    || (l.zuletztAusgeuebt.plusJahre 2).lt stichtag || l.nichtSachkundig)

/-! ## Sätze -/

/-- § 12 Abs 4: Die fachliche Eignung ändert an der Streichung nach Abs 4 nichts (ausgewiesen: entfaltet die Definition). -/
theorem fachliche_eignung_kein_streichungsgrund (stichtag : Datum) (u k f : Bool) :
    waerterZuStreichen stichtag u k f = waerterZuStreichen stichtag u k false := rfl

/-- § 13 Abs 1 lit a: Ohne Anschluss an ein Leitsystem für Fernnotrufe ist kein Unternehmen beauftragbar (ausgewiesen: entfaltet
    die Definition). -/
theorem ohne_fernueberwachung_kein_unternehmen (stichtag : Datum) (s v u : Bool) (g : Wertung) (h : stichtag.lt fassungAb = false) :
    unternehmenBeauftragbar stichtag s false g v u = .nein := by
  cases s <;> cases g <;> simp [unternehmenBeauftragbar, h, Wertung.ofBool, Wertung.und]

/-- § 15 Abs 2 lit a: Die verlangte Praxis sinkt mit der höheren Ausbildung. -/
theorem praxis_sinkt :
    praxisMonate .masterTechnischeUniversitaet < praxisMonate .bachelorOderFachhochschule ∧
      praxisMonate .bachelorOderFachhochschule < praxisMonate .htl := by decide

/-- § 15 Abs 5: Ein wirtschaftlich abhängiger Bewerber ist nie zu bestellen. -/
theorem abhaengig_nie_bestellbar (stichtag : Datum) (b : Bewerbung) (h : b.wirtschaftlichAbhaengig = true)
    (ht : stichtag.lt prueferAb = false) : bestellbar stichtag b = .nein := by
  cases hv : b.verlaesslich <;> cases hz : praxisNachgewiesen b <;> cases hr : b.richtungPasst <;>
    cases hf : b.besondereBefaehigung <;> simp [bestellbar, ht, h, hv, hz, hr, hf, Wertung.ofBool, Wertung.und]

/-! ## Beispiele -/

example : betreuungSichergestellt ⟨2027, 1, 1⟩ false true false = some true := by decide
example : betreuungSichergestellt ⟨2027, 1, 1⟩ false false true = some true := by decide
example : betreuungSichergestellt ⟨2027, 1, 1⟩ false false false = some false := by decide
example : betreuungSichergestellt ⟨2013, 1, 1⟩ false true true = none := by decide
example : betreuungSichergestellt ⟨2015, 1, 1⟩ false true false = some true := by decide
example : betreuungSichergestellt ⟨2014, 1, 31⟩ true true false = none := by decide
example : prueferAnzeige ⟨2014, 1, 15⟩ false false false = some true := by decide
example : prueferAnzeige ⟨2014, 1, 15⟩ true false false = none := by decide
example : prueferAnzeige ⟨2027, 1, 1⟩ false false false = some true := by decide
example : prueferAnzeige ⟨2027, 1, 1⟩ true false false = some false := by decide
example : betreuungSichergestellt ⟨2027, 1, 1⟩ true false false = none := by decide
example : prueferAnzeige ⟨2027, 1, 1⟩ false true false = some false := by decide
example : prueferAnzeige ⟨2027, 1, 1⟩ false false true = some false := by decide
example : prueferAnzeige ⟨2013, 1, 1⟩ false false false = none := by decide

example : waerterDarfTaetigSein ⟨2027, 1, 1⟩ false true false = some true := by decide
example : waerterDarfTaetigSein ⟨2027, 1, 1⟩ false false false = some false := by decide
example : waerterDarfTaetigSein ⟨2027, 1, 1⟩ false true true = some false := by decide
example : waerterDarfTaetigSein ⟨2013, 1, 1⟩ false true false = none := by decide
example : waerterDarfTaetigSein ⟨2027, 1, 1⟩ true false false = none := by decide
example : waerterDarfTaetigSein ⟨2027, 1, 1⟩ true false true = some false := by decide
example : waerterZuStreichen ⟨2027, 1, 1⟩ true false false = some true := by decide
example : waerterZuStreichen ⟨2027, 1, 1⟩ false true false = some true := by decide
example : waerterZuStreichen ⟨2027, 1, 1⟩ false false true = some false := by decide
example : waerterZuStreichen ⟨2027, 1, 1⟩ false false true = waerterZuStreichen ⟨2027, 1, 1⟩ false false false :=
  fachliche_eignung_kein_streichungsgrund _ _ _ _
example : waerterZuStreichen ⟨2013, 1, 1⟩ true true true = none := by decide

example : unternehmenBeauftragbar ⟨2027, 1, 1⟩ true true .ja true false = .ja := by decide
example : unternehmenBeauftragbar ⟨2027, 1, 1⟩ true true .ja true true = .nein := by decide
example : unternehmenBeauftragbar ⟨2027, 1, 1⟩ false true .ja true false = .nein := by decide
example : unternehmenBeauftragbar ⟨2027, 1, 1⟩ true true .ja false false = .nein := by decide
example : unternehmenBeauftragbar ⟨2027, 1, 1⟩ true false .ja true false = .nein :=
  ohne_fernueberwachung_kein_unternehmen _ _ _ _ _ (by decide)
example : unternehmenBeauftragbar ⟨2027, 1, 1⟩ true true .offen true false = .offen := by decide
example : unternehmenBeauftragbar ⟨2013, 1, 1⟩ true true .ja true false = .offen := by decide
example : unternehmenZuUntersagen ⟨2027, 1, 1⟩ .ja = .ja := by decide
example : unternehmenZuUntersagen ⟨2027, 1, 1⟩ .nein = .nein := by decide
example : unternehmenZuUntersagen ⟨2013, 1, 1⟩ .ja = .offen := by decide

example : darfEintragen ⟨2027, 1, 1⟩ .aufzugspruefer .sonstige = some true := by decide
example : darfEintragen ⟨2027, 1, 1⟩ .behoerde .sonstige = some true := by decide
example : darfEintragen ⟨2027, 1, 1⟩ .waerter .sonstige = some false := by decide
example : darfEintragen ⟨2027, 1, 1⟩ .ausfuehrendesUnternehmen .behebungsbestaetigung = some true := by decide
example : darfEintragen ⟨2027, 1, 1⟩ .ausfuehrendesUnternehmen .betreuungsvermerk = some false := by decide
example : darfEintragen ⟨2027, 1, 1⟩ .betreiber .betreuungsvermerk = some true := by decide
example : darfEintragen ⟨2027, 1, 1⟩ .betreiber .behebungsbestaetigung = some false := by decide
example : darfEintragen ⟨2027, 1, 1⟩ .waerter .kenntnisnahme = some true := by decide
example : darfEintragen ⟨2027, 1, 1⟩ .betreuungsunternehmen .kenntnisnahme = some true := by decide
example : darfEintragen ⟨2027, 1, 1⟩ .betreiber .kenntnisnahme = some false := by decide
example : darfEintragen ⟨2013, 1, 1⟩ .behoerde .sonstige = none := by decide

/-- Eine Bewerbung mit HTL-Abschluss und drei Jahren im Aufzugsbau. -/
def musterBewerbung : Bewerbung :=
  { besondereBefaehigung := .ja, ausbildung := .htl, richtungPasst := .ja, praxisDauerMonate := 36, praxisart := .aufzugsbau, zusammenhang := .ja, andersNachgewiesen := false,
    schriftlich := true, verlaesslich := .ja, wirtschaftlichAbhaengig := false }

example : bestellbar ⟨2027, 1, 1⟩ musterBewerbung = .ja := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with praxisDauerMonate := 35 } = .nein := by decide
example : bestellbar ⟨2027, 1, 1⟩
    { musterBewerbung with ausbildung := .masterTechnischeUniversitaet, praxisDauerMonate := 18 } = .ja := by decide
example : bestellbar ⟨2027, 1, 1⟩
    { musterBewerbung with ausbildung := .masterTechnischeUniversitaet, praxisDauerMonate := 17 } = .nein := by decide
example : bestellbar ⟨2027, 1, 1⟩
    { musterBewerbung with ausbildung := .bachelorOderFachhochschule, praxisDauerMonate := 24 } = .ja := by decide
example : bestellbar ⟨2027, 1, 1⟩
    { musterBewerbung with ausbildung := .bachelorOderFachhochschule, praxisDauerMonate := 23 } = .nein := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with praxisart := .pruefungUnterLeitung } = .ja := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with praxisart := .benannteStelle } = .ja := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with praxisart := .andere } = .nein := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with praxisart := .andere, andersNachgewiesen := true } = .offen := by
  decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with zusammenhang := .nein } = .nein := by decide
example : bestellbar ⟨2027, 1, 1⟩
    { musterBewerbung with praxisart := .andere, andersNachgewiesen := true, zusammenhang := .nein } = .nein := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with richtungPasst := .nein } = .nein := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with richtungPasst := .offen } = .offen := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with besondereBefaehigung := .offen } = .offen := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with besondereBefaehigung := .nein } = .nein := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with schriftlich := false } = .nein := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with verlaesslich := .offen } = .offen := by decide
example : bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with wirtschaftlichAbhaengig := true } = .nein :=
  abhaengig_nie_bestellbar _ _ rfl (by decide)
example : bestellbar ⟨2021, 5, 31⟩ musterBewerbung = .offen := by decide

example : giltAlsBestellt ⟨2027, 1, 1⟩ false true = some true := by decide
example : giltAlsBestellt ⟨2027, 1, 1⟩ true false = some true := by decide
example : giltAlsBestellt ⟨2027, 1, 1⟩ false false = some false := by decide
example : giltAlsBestellt ⟨2021, 5, 31⟩ true true = none := by decide

/-- Keiner der Gründe; zuletzt ausgeübt am 1. März 2027. -/
def musterLage : Widerrufslage :=
  { wiederholterVerstoss := false, eigenesVerlangen := false, voraussetzungWeggefallen := false, zurueckgelegt := false,
    zuletztAusgeuebt := ⟨2027, 3, 1⟩, nichtSachkundig := false }

example : zuWiderrufen ⟨2029, 3, 1⟩ musterLage = some false := by decide +kernel
example : zuWiderrufen ⟨2029, 3, 2⟩ musterLage = some true := by decide +kernel
example : zuWiderrufen ⟨2027, 4, 1⟩ { musterLage with wiederholterVerstoss := true } = some true := by decide +kernel
example : zuWiderrufen ⟨2027, 4, 1⟩ { musterLage with eigenesVerlangen := true } = some true := by decide +kernel
example : zuWiderrufen ⟨2027, 4, 1⟩ { musterLage with voraussetzungWeggefallen := true } = some true := by decide +kernel
example : zuWiderrufen ⟨2027, 4, 1⟩ { musterLage with zurueckgelegt := true } = some true := by decide +kernel
example : zuWiderrufen ⟨2027, 4, 1⟩ { musterLage with nichtSachkundig := true } = some true := by decide +kernel
example : zuWiderrufen ⟨2021, 5, 31⟩ musterLage = none := by decide

end AustrianLawLean.KtnAG.Personen
