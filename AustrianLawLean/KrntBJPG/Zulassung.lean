import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Kärntner Berufsjäger- und Jagdaufseherprüfungsgesetz, K-BJPG: Zulassung zur Berufsjägerprüfung, Termin, Fachkurse, Wiederholung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026.
Fassung: § 4 (`LKT12000338`), § 7 (`LKT40005335`), § 9 (`LKT12000343`), § 11 (`LKT12000345`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 4 Abs 2:** „Der Landesjägermeister hat den Prüfungstermin mindestens drei Monate vorher festzulegen und in der Kärntner
  Landeszeitung sowie im Mitteilungsblatt der Kärntner Jägerschaft kundzumachen. In einem Kalenderjahr darf nur ein
  Prüfungstermin festgelegt werden.“
* **§ 7 Abs 1 (Eingang):** „Voraussetzung für die Zulassung zur Berufsjägerprüfung ist, daß der Prüfungswerber“
* **§ 7 Abs 1 lit a:** „das 18. Lebensjahr vollendet hat,“
* **§ 7 Abs 1 lit e (Auszug):** „durch mindestens drei Jahre als Jagdpraktikant in einem Praxisbetrieb hauptberuflich verwendet
  wurde und während dieser Verwendungszeit durch zwei volle Jahre im Besitz von Jagdkarten war und während dieser Verwendungszeit
  überdies ein Tagebuch über seine jagdliche Verwendung geführt hat, wobei auf diese dreijährige Praxiszeit Zeiten eines
  erfolgreich abgeschlossenen, mindestens zehnwöchigen Kurses […] und Zeiten einer erfolgreich abgeschlossenen Forst-Fachschule
  […] anzurechnen sind,“
* **§ 7 Abs 1 lit f:** „Fachkurse nach § 9 erfolgreich besucht hat,“
* **§ 7 Abs 1 lit h:** „die gesetzliche Schulpflicht unter Erreichung des Lehrziels erfüllt hat.“
* **§ 7 Abs 3:** „Der Landesjägermeister hat die im Abs 1 lit e und f geforderten Voraussetzungen nachzusehen, wenn der
  Nachsichtswerber mindestens zehn Jahre im Jagdschutzdienst tätig war und seine hinreichende tatsächliche Befähigung anzunehmen
  ist.“
* **§ 9 Abs 1:** „Bewerber für die Zulassung zur Berufsjägerprüfung haben den erfolgreichen Besuch von zwei jagdlichen
  Fachkursen nachzuweisen.“
* **§ 9 Abs 3:** „Fachkurse nach Abs 2 dürfen zusammen nicht länger als zwölf Wochen dauern […].“
* **§ 11 Abs 4:** „Wurde die Prüfung nicht bestanden, ist der Prüfling berechtigt, die Prüfung zu wiederholen. […] Die Prüfung darf nicht öfter als dreimal wiederholt werden.“

Annahmen (Lesarten, im Modell ausdrücklich):
* **Zeitpunkt der Zulassung:** § 7 Abs 1 lit a und die Befähigung nach Abs 3 werden am Tag der Entscheidung über die Zulassung
  geprüft (`Bewerber.zulassungstag`). Der Wortlaut sagt nicht, ob der Antrag oder die Entscheidung maßgeblich ist.
* **Vollendung des 18. Lebensjahres:** am 18. Geburtstag (`Datum.plusJahre`, für den 29. Februar: 28. Februar). Das ist eine
  Rechenregel, keine Frage des Wortlauts.
* **Anrechnung (lit e):** Kurs- und Forstzeiten zählen nur zur dreijährigen Praxiszeit, nicht zu den zwei Jahren Jagdkarten (Lesart).
* **Fachkurse (lit f, § 9 Abs 1, Abs 4):** Die Zahl `Bewerber.fachkurse` enthält gleichwertige Ersatzkurse nach § 9 Abs 4, die der
  Landesjägermeister anerkannt hat (Eingabe).
* **Nachsicht (§ 7 Abs 3):** Sie greift nur in den genannten Fällen (zehn Jahre und Befähigung). In den übrigen Fällen bleiben lit e
  und f Voraussetzungen (Lesart: die Nachsicht ist eine Ausnahme und keine allgemeine Befreiung).
* **Termin (§ 4 Abs 2):** „mindestens drei Monate vorher“ wird vom Prüfungstag aus mit `DatumZurueck.monateZurueck` gerechnet (Monatsende wird geklemmt, wie dort
  festgelegt). Ein Fristende auf Samstag, Sonntag oder Feiertag ist hier nicht berührt, weil das Gesetz dafür keine Regel nennt.
* **Stichtag der Fassung:** § 7 gilt in dieser Fassung seit 1. März 2009 (`Dokumentnummer` `LKT40005335`, Angabe im RIS). Für
  Zulassungen vor diesem Tag ist das Ergebnis `offen`: die frühere Fassung ist hier nicht geprüft.

## Rechtsprechung

Keine Entscheidung zu diesem Gesetz im Rechtsinformationssystem gefunden (Suche nach dem Titel in Vwgh, Lvwg, Vfgh; ohne Treffer).

## Spannungen

Keine.

## Befunde

* Fehlt die Schulpflicht (§ 7 Abs 1 lit h), lautet das Ergebnis `nichtZugelassen`, auch wenn Wertungen offen sind
  (`zulassung_feststehend_schlaegt_offen`; bewiesen für die Schulpflicht, nicht für jede Voraussetzung).
* Die Nachsicht des § 7 Abs 3 ist nur bei mindestens zehn Jahren Jagdschutzdienst zu prüfen; darunter bleibt die Praxiszeit
  Voraussetzung, auch bei offener Befähigung (`praxis_unter_zehn_jahren_nein`).
* Die Wiederholung ist nach § 11 Abs 4 höchstens dreimal möglich: nach dem dritten Wiederholungsversuch gibt es keine weitere
  (`wiederholung_nach_drei_nein`).

## Geltungsbeginn

Gelesen: § 16 (Inkrafttreten am Monatsersten nach der Kundmachung) und die Übergangsbestimmungen der Anlage 1 zu den Änderungen
LGBl 9/2001 (Betrag bis 31. Dezember 2001), LGBl 7/2004 (Anerkennungen und anhängige Verfahren), LGBl 49/2007 (Forstwirte und Förster)
und LGBl 65/2012 (Monatserster). Die Zulassungsregeln dieses Moduls gelten für Zulassungen ab 1. März 2009 (`fassungGilt`; Beginn
der geltenden Fassung des § 7 im RIS). Für frühere Zulassungen ist das Ergebnis `offen`, und die frühere Fassung ist hier nicht geprüft.

## Nicht modelliert

* § 2 und § 2a (Anerkennung auswärtiger Prüfungen und Ausbildungen nach dem K-BQAG): Anerkennungsverfahren, Zeugnisse und
  Verweis auf ein anderes Landesgesetz.
* § 3, § 3a, § 3b, § 3c (Kosten, Beleihung der Kärntner Jägerschaft, Oberbehörde, Verfahrensrecht): Organisation.
* § 5 und § 13 (Prüfungskommission, Ausschließungsgründe nach Abs 6, Entschädigung nach Abs 5): Besetzung und Verordnung.
* § 6 (Gebühr und Zulassungsbescheid): die Höhe setzt eine Verordnung fest; die Nachsicht der Gebühr bei ungünstigen
  wirtschaftlichen Verhältnissen und der Ausschluss der Rückerstattung bei Rücktritt während der Prüfung oder Nichtbestehen (Abs 2,
  Entscheidung nach Abs 3) sind nicht modelliert.
* § 7 Abs 1 lit b (entfallen), lit c (Jagdkarte, § 37 K-JG) und lit g (Forstschutzorgan, K-LWFG): nur als Wertung eingegeben.
* § 7 Abs 2 (Beilagen): Aufzählung von Unterlagen ohne Rechtsfolge außer der Strafregisterbescheinigung (höchstens drei Monate alt).
* § 8 (Praxisbetrieb): Anerkennung und Widerruf eines Betriebs, Verwaltungsentscheidung.
* § 9 Abs 2, Abs 5 (Lehrpläne durch Verordnung, Kostentragung): Verordnung und Organisation.
* § 10 und § 11 Abs 1 bis 3 (Abhaltung, Notenstufen, Zeugnis, Berufsbezeichnung): Prüfungsablauf; § 10 Abs 4 (fünf Themen, zweieinhalb
  Stunden) ist nicht gerechnet.
* § 12, § 13, § 14 (Jagdaufseherprüfung): nur für Jagdaufseher. § 14 Abs 2 weicht dort ab (Jagddienst statt Praxisbetrieb, Jagdkarten
  ohne Unterbrechung, keine Tagebuch- und Fachkurspflicht, österreichische Staatsbürgerschaft).
* § 1 Abs 3 und 4 (Forstwirte, Förster, Forstassistenten und Forstadjunkten, gleichgestellt unter Bedingungen): nicht modelliert; das Modell kennt nur Berufsjäger und Jagdaufseher nach Prüfung.
* § 4 Abs 2 Satz 1 wirkt über die Kundmachung (Kärntner Landeszeitung, Mitteilungsblatt): die Kundmachung wird nicht geprüft.
* § 14a bis § 16 und Anlage 1 (Übergangsbestimmungen, Umsetzung von Unionsrecht, Beträge in Schilling und Euro): nicht Gegenstand dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 7, 9 und 11 K-BJPG (Kärnten): Termin, Zulassung und Nachsicht, Fachkurse, Wiederholung | `zulassung_feststehend_schlaegt_offen`, `praxis_unter_zehn_jahren_nein`

namespace AustrianLawLean.KrntBJPG.Zulassung

open AustrianLawLean.Grundlagen

/-- Ergebnis der Zulassung zur Berufsjägerprüfung (§ 7 Abs 1 und 3). `offen`: ein Merkmal ist nicht entschieden. -/
inductive Ergebnis where
  | zugelassen
  | nichtZugelassen
  | offen
  deriving DecidableEq, Repr

/-- Tatsachen über den Prüfungswerber. Jedes Feld ist Pflicht; es gibt keine Voreinstellung. -/
structure Bewerber where
  /-- Geburtsdatum (§ 7 Abs 1 lit a). -/
  geburt : Datum
  /-- Tag der Entscheidung über die Zulassung (Lesart, siehe Kopf). -/
  zulassungstag : Datum
  /-- Ganze Monate hauptberuflicher Verwendung als Jagdpraktikant in einem Praxisbetrieb (§ 7 Abs 1 lit e). -/
  praxisMonate : Nat
  /-- Anrechenbare Zeiten in Monaten: Kurs und Forst-Fachschule (§ 7 Abs 1 lit e, Anrechnung zur Praxiszeit). -/
  anrechnungMonate : Nat
  /-- Ganze Monate im Besitz von Jagdkarten während der Verwendung (§ 7 Abs 1 lit e, zwei volle Jahre); höchstens so viele wie die Verwendung. -/
  jagdkartenMonate : Nat
  /-- Tagebuch über die jagdliche Verwendung geführt (§ 7 Abs 1 lit e). -/
  tagebuch : Bool
  /-- Anerkannte Fachkurse nach § 9, einschließlich anerkannter Ersatzkurse (§ 7 Abs 1 lit f, § 9 Abs 1 und 4). -/
  fachkurse : Nat
  /-- Schulpflicht unter Erreichung des Lehrziels erfüllt (§ 7 Abs 1 lit h). -/
  schulpflicht : Bool
  /-- Jahre im Jagdschutzdienst (§ 7 Abs 3). -/
  jagdschutzJahre : Nat

/-- Wertungen, die das Gesetz dem Landesjägermeister überlässt. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Wertungen where
  /-- Körperliche und geistige Eignung zum Jagdschutzdienst (§ 7 Abs 1 lit d). -/
  eignung : Wertung.Wertung
  /-- Voraussetzungen für die Ausstellung einer Jagdkarte nach § 37 K-JG (§ 7 Abs 1 lit c). -/
  jagdkarte : Wertung.Wertung
  /-- Voraussetzungen für die Bestätigung als Forstschutzorgan nach § 11 Abs 2 lit b bis d K-LWFG (§ 7 Abs 1 lit g). -/
  forstschutz : Wertung.Wertung
  /-- Hinreichende tatsächliche Befähigung (§ 7 Abs 3). -/
  befaehigung : Wertung.Wertung

/-- Stichtag der Fassung des § 7 (seit 1. März 2009 im RIS). Vor diesem Tag ist das Ergebnis `offen`. -/
def fassungStichtag : Datum := ⟨2009, 3, 1⟩

/-- Die Fassung gilt für den Zulassungstag. -/
def fassungGilt (tag : Datum) : Bool := Datum.le fassungStichtag tag

/-- § 7 Abs 1 lit a: das 18. Lebensjahr ist am Zulassungstag vollendet. -/
def alterErfuellt (b : Bewerber) : Bool :=
  Datum.le (Datum.plusJahre b.geburt 18) b.zulassungstag

/-- § 7 Abs 1 lit e: drei Jahre Praxiszeit mit den anrechenbaren Zeiten, zwei volle Jahre Jagdkarten und das Tagebuch.
Lesart: die Anrechnung zählt nur zur dreijährigen Praxiszeit. -/
def praxisErfuellt (b : Bewerber) : Bool :=
  36 ≤ b.praxisMonate + b.anrechnungMonate && 24 ≤ b.jagdkartenMonate && b.jagdkartenMonate ≤ b.praxisMonate && b.tagebuch

/-- § 7 Abs 1 lit f und § 9 Abs 1: zwei Fachkurse. -/
def fachkurseErfuellt (b : Bewerber) : Bool := 2 ≤ b.fachkurse

/-- § 7 Abs 3: Die Nachsicht von lit e und f greift bei mindestens zehn Jahren Jagdschutzdienst, sonst nicht (Lesart). -/
def nachsichtGilt (b : Bewerber) (w : Wertungen) : Wertung.Wertung :=
  if 10 ≤ b.jagdschutzJahre then w.befaehigung else Wertung.Wertung.nein

/-- Lit e, mit Nachsicht nach Abs 3. -/
def praxisW (b : Bewerber) (w : Wertungen) : Wertung.Wertung :=
  Wertung.Wertung.oder (Wertung.Wertung.ofBool (praxisErfuellt b)) (nachsichtGilt b w)

/-- Lit f, mit Nachsicht nach Abs 3. -/
def fachW (b : Bewerber) (w : Wertungen) : Wertung.Wertung :=
  Wertung.Wertung.oder (Wertung.Wertung.ofBool (fachkurseErfuellt b)) (nachsichtGilt b w)

/-- Alle Voraussetzungen des § 7 Abs 1 als eine Wertung: `ja` erfüllt, `nein` feststehend fehlend, sonst `offen`. -/
def voraussetzungen (b : Bewerber) (w : Wertungen) : Wertung.Wertung :=
  Wertung.Wertung.und
    (Wertung.Wertung.und (Wertung.Wertung.und (Wertung.Wertung.ofBool (alterErfuellt b)) (praxisW b w))
      (Wertung.Wertung.und (fachW b w) (Wertung.Wertung.ofBool b.schulpflicht)))
    (Wertung.Wertung.und (Wertung.Wertung.und w.eignung w.jagdkarte) w.forstschutz)

/-- Die Zulassung ohne Rücksicht auf den Stichtag der Fassung. -/
def zulassungInFassung (b : Bewerber) (w : Wertungen) : Ergebnis :=
  match voraussetzungen b w with
  | .ja => .zugelassen
  | .nein => .nichtZugelassen
  | .offen => .offen

/-- Ergebnis der Zulassung (§ 7 Abs 1 und 3); vor dem Stichtag der Fassung `offen`. -/
def zulassung (b : Bewerber) (w : Wertungen) : Ergebnis :=
  if fassungGilt b.zulassungstag = true then zulassungInFassung b w else .offen

/-- § 4 Abs 2: der Termin ist mindestens drei Monate vorher festgelegt, und im Kalenderjahr gibt es nur einen Termin.
`termineImJahr` zählt diesen Termin mit. -/
def terminZulaessig (festgelegt pruefung : Datum) (termineImJahr : Nat) : Bool :=
  Datum.le festgelegt (DatumZurueck.monateZurueck pruefung 3) && termineImJahr ≤ 1

/-- § 9 Abs 3: die Fachkurse dauern zusammen höchstens zwölf Wochen. -/
def fachkursDauerZulaessig (wochen : Nat) : Bool := wochen ≤ 12

/-- § 11 Abs 4: nach einer nicht bestandenen Prüfung ist eine Wiederholung zulässig, höchstens dreimal. -/
def wiederholungZulaessig (nichtBestanden : Bool) (bereitsWiederholt : Nat) : Bool :=
  nichtBestanden && bereitsWiederholt < 3

/-! ## Beispiele und Sätze -/

/-- Ein Bewerber, der alle Voraussetzungen erfüllt (Stichtag 2026, Geburt am 31. Dezember 2008). -/
def beispielBewerber : Bewerber :=
  { geburt := ⟨2008, 12, 31⟩, zulassungstag := ⟨2026, 12, 31⟩, praxisMonate := 36, anrechnungMonate := 0,
    jagdkartenMonate := 24, tagebuch := true, fachkurse := 2, schulpflicht := true, jagdschutzJahre := 0 }

/-- Ein Bewerber mit zwölf Jahren Jagdschutzdienst, aber zu wenig Praxiszeit (Nachsicht). -/
def beispielNachsicht : Bewerber :=
  { beispielBewerber with praxisMonate := 20, jagdkartenMonate := 20, jagdschutzJahre := 12 }

example : alterErfuellt beispielBewerber = true := by decide
example : alterErfuellt { beispielBewerber with zulassungstag := ⟨2026, 12, 30⟩ } = false := by decide
example : alterErfuellt { beispielBewerber with geburt := ⟨2009, 1, 1⟩ } = false := by decide

example : praxisErfuellt { beispielBewerber with praxisMonate := 30, anrechnungMonate := 6 } = true := by decide
example : praxisErfuellt { beispielBewerber with praxisMonate := 30, anrechnungMonate := 5 } = false := by decide
example : praxisErfuellt { beispielBewerber with jagdkartenMonate := 23 } = false := by decide

example : zulassung beispielBewerber ⟨.ja, .ja, .ja, .offen⟩ = .zugelassen := by decide
example : zulassung beispielBewerber ⟨.ja, .nein, .ja, .offen⟩ = .nichtZugelassen := by decide
example : zulassung beispielBewerber ⟨.ja, .offen, .ja, .offen⟩ = .offen := by decide

example : zulassung beispielNachsicht ⟨.ja, .ja, .ja, .ja⟩ = .zugelassen := by decide
example : zulassung beispielNachsicht ⟨.ja, .ja, .ja, .offen⟩ = .offen := by decide
example : zulassung beispielNachsicht ⟨.ja, .ja, .ja, .nein⟩ = .nichtZugelassen := by decide

/-- Vor dem 1. März 2009 `offen`, ab diesem Tag gelten die Regeln; die Grenze ist ein Tag. -/
example : zulassung { beispielBewerber with geburt := ⟨1980, 1, 1⟩, zulassungstag := ⟨2009, 2, 28⟩ } ⟨.ja, .ja, .ja, .ja⟩ = .offen := by decide
example : zulassung { beispielBewerber with geburt := ⟨1980, 1, 1⟩, zulassungstag := ⟨2009, 3, 1⟩ } ⟨.ja, .ja, .ja, .ja⟩ = .zugelassen := by decide

example : terminZulaessig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 1 = true := by decide
example : terminZulaessig ⟨2026, 6, 1⟩ ⟨2026, 8, 31⟩ 1 = false := by decide
example : terminZulaessig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ 1 = false := by decide
example : terminZulaessig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 2 = false := by decide

example : fachkursDauerZulaessig 12 = true ∧ fachkursDauerZulaessig 13 = false := by decide
example : wiederholungZulaessig true 2 = true ∧ wiederholungZulaessig true 3 = false := by decide
example : wiederholungZulaessig false 0 = false := by decide

/-- Feststehend schlägt offen: fehlt die Schulpflicht, ist in der geltenden Fassung nicht zuzulassen, welche Wertungen auch offen sind. -/
theorem zulassung_feststehend_schlaegt_offen (b : Bewerber) (w : Wertungen) (hf : fassungGilt b.zulassungstag = true)
    (hs : b.schulpflicht = false) : zulassung b w = .nichtZugelassen := by
  have h : voraussetzungen b w = Wertung.Wertung.nein := by
    unfold voraussetzungen
    rw [hs]
    generalize praxisW b w = p
    generalize fachW b w = q
    generalize Wertung.Wertung.ofBool (alterErfuellt b) = a
    generalize Wertung.Wertung.und (Wertung.Wertung.und w.eignung w.jagdkarte) w.forstschutz = r
    cases a <;> cases p <;> cases q <;> cases r <;> rfl
  unfold zulassung zulassungInFassung
  rw [ite_eq_left hf, h]

/-- Ohne Nachsicht (unter zehn Jahren) bleibt die Praxiszeit Voraussetzung: fehlt sie, ist das Ergebnis `nein`, nie `offen`. -/
theorem praxis_unter_zehn_jahren_nein (b : Bewerber) (w : Wertungen) (hj : b.jagdschutzJahre < 10)
    (hp : praxisErfuellt b = false) : praxisW b w = Wertung.Wertung.nein := by
  have hn : ¬ 10 ≤ b.jagdschutzJahre := by omega
  unfold praxisW nachsichtGilt
  simp [hn, hp, Wertung.Wertung.oder, Wertung.Wertung.ofBool]

/-- Ab dem dritten Wiederholungsversuch (drei Wiederholungen bereits gemacht) ist keine weitere zulässig. -/
theorem wiederholung_nach_drei_nein (b : Bool) (n : Nat) (hn : 3 ≤ n) : wiederholungZulaessig b n = false := by
  unfold wiederholungZulaessig
  have : ¬ n < 3 := by omega
  cases b <;> simp [this]

end AustrianLawLean.KrntBJPG.Zulassung
