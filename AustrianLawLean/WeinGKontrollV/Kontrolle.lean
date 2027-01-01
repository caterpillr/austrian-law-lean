import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WeinGFormularV.Formblaetter

/-!
# Weingesetz-Kontrollverordnung: Brennwert (§ 1 Abs 5 und 6) und Einspruch gegen einen Schutzantrag (§ 5 Abs 4)

Keine Rechtsauskunft. Siehe README.

Fassung: Gesetzesnummer `20006757`, § 1 (`NOR40265223`), § 2 (`NOR40117418`), § 3 (`NOR40117419`), § 4 (`NOR40265224`), § 5 (`NOR40117421`).

Weingesetz-Kontrollverordnung (Gesetzesnummer `20006757`). Zitierte Bestimmungen: § 1 Abs 4 bis 6 in der Fassung
seit 17. September 2024 (`NOR40265223`) und § 5 Abs 4 (`NOR40117421`, seit 30. April 2010 unverändert).

Zitate (wörtlich aus dem RIS-Text):
* § 1 Abs 5: „Der Umrechnungsfaktor von kJ in kcal ist mit 0,239 anzunehmen.“ und „Zur Berechnung des Brennwertes auf 100 ml,
  muss dieser durch 10 geteilt werden.“ Die Formel selbst steht im Text als Folge von Multiplikationen und Summen (Alkohol mal 29,
  Gesamtzucker mal 17, titrierbare Gesamtsäure mal 13, zuckersäurefreier Extrakt mal 4,2, in kJ je Liter).
* § 1 Abs 6: „auf der Basis des gemäß Abs. 4 Z 3 analytisch ermittelten Glyceringehalts zu bestimmen und auszuweisen“.
* § 5 Abs 4: „Innerhalb einer Frist von 2 Monaten ab dem Erscheinungsdatum der einschlägigen Fachpublikation“ können Personen
  mit einem berechtigten Interesse Einspruch erheben.

Lesarten (nicht im Gesetz entschieden):
* **Formel für Abs 5:** Der Zuckergehalt ist der Gesamtzucker (Glucose und Fructose); der zuckersäurefreie Extrakt ist der
  Extrakt aus Abs 4 Z 1 lit. f (zuckerfreier Extrakt). Die Eingaben sind g/l, exakt gerechnet.
* **Rundung:** Der Text sagt nichts zur Rundung des Brennwerts. Das Modell rundet nicht; der Wert ist exakt.
* **Fassungen:** Die Fassung bis 16. September 2024 enthält nach dem Zwischenspeicher keinen Brennwert. Für Stichtage davor gibt `brennwertAm` `none` aus.
* **COVID-19 (2020):** Ein Einspruch ist ein Schritt in einem Verfahren vor dem Bundesminister. Eine Frist, die in die Hemmung
  vom 22. März bis 30. April 2020 (COVID-19-VwBG) reicht, ist für einen Eingang ab dem 22. März 2020 bis 100 Tage nach dem
  rechnerischen Ende `offen`, weil die Hemmung nicht geprüft ist. Ein Eingang vor dem 22. März 2020 ist rechtzeitig, wenn er vor dem
  Fristende liegt.
* **Zählweise der Frist (§ 5 Abs 4):** Die Frist endet am Tag des zweiten Monats, der dem Erscheinungstag entspricht. Ob der
  Tag des Erscheinens mitzählt, sagt der Text nicht (Lesart: er zählt nicht mit). Fällt das Ende auf einen Samstag, Sonntag
  oder gesetzlichen Feiertag, ist das Ergebnis `offen` (Verschiebung nicht geregelt, siehe `WeinGFormularV.Formblaetter`).
* **Eingang vor dem Erscheinen:** Die Frist läuft „ab dem Erscheinungsdatum“; für einen früheren Eingang ist das Ergebnis `offen`.

## Geltungsbeginn

Die Verordnung gilt in dieser Fassung für die Einspruchsfrist seit 30. April 2010. Den Brennwert nach § 1 Abs 5 gibt das Modell
nur für Stichtage ab 17. September 2024 aus.

## Rechtsprechung

Eine Abfrage zum Weingesetz 2009 beim Verwaltungsgerichtshof (1. Jänner 2027) ergab sechs Rechtssatz-Treffer; diese Verordnung ist
in der Trefferliste nicht genannt. Zu § 1 Abs 5 und 6 und § 5 Abs 4 dieser Verordnung ist kein Rechtssatz bekannt.

## Befunde

* **Der Brennwert ist für Prädikatswein im Text nicht berechenbar.** § 1 Abs 5 gilt für DAC, Qualitätswein und Kabinettswein;
  Prädikatswein nennt Abs 5 nicht. Abs 6 verlangt für Prädikatswein den Brennwert auf der
  Basis des Glyceringehalts, gibt aber keine Formel an. Das Modell gibt dafür `none` aus (`brennwert_praedikat_ohne_formel`, ausgewiesen: entfaltet die Definition).
* **Die Einspruchsfrist ist eine Frist mit Werktagsrand.** Eingang nach dem Fristende, aber vor dem nächsten Werktag, ist `offen`.
* **Die übrigen Voraussetzungen des Einspruchs** (im Bundesgebiet ansässig, berechtigtes Interesse, ausreichend begründete
  Erklärung) sind nicht als Ergebnis modelliert; die Frist allein entscheidet hier nicht über die Zulässigkeit.

## Nicht modelliert

* § 1 Abs 1 bis 3 (jährliche Kontrolle, Stichproben, Kontrollplan): Verfahren und Zuständigkeit, keine Zahl.
* § 1 Abs 4 (Parameterliste der analytischen Untersuchung): ein Untersuchungsumfang ohne Rechtsfolge im Modell; nur Alkohol,
  Zucker, Säure und Extrakt gehen in den Brennwert ein.
* § 2 (Landwein), § 3 (Wein ohne geschützte Ursprungsbezeichnung: Zertifizierung, Betriebsnummer), § 4 (Analyse bei Verkehrsfähigkeit
  und Sturm, Parameterlisten).
* § 5 Abs 1 bis 3 und 5 (Schutzantrag, Prüfung durch den Bundesminister, Veröffentlichung), und die Voraussetzungen des Einspruchs
  nach § 5 Abs 4 (siehe Befunde).
* Das Unionsrecht, auf das die Verordnung verweist: Die Verordnung (EG) Nr. 607/2009 ist durch Art. 60 der Delegierten Verordnung
  (EU) 2019/33 aufgehoben, die Verordnung (EG) Nr. 1234/2007 (von § 5 über ihre Änderung genannt) durch Art. 230 der Verordnung
  (EU) Nr. 1308/2013 (mit Ausnahmen; CELLAR, abgerufen 1. Jänner 2027). Was an ihre Stelle getreten ist, ist nicht geprüft.
* Die Fassung des § 1 vor dem 17. September 2024 und die Fassung des § 4 vor demselben Tag.

Zuordnung der übrigen Stellen:

@nicht-modelliert 20006757/p1/abs1: Jährliche Kontrolle durch die Kontrollbehörden: Verfahren, keine Zahl.
@nicht-modelliert 20006757/p1/abs2: Stichproben und systematische Kontrolle: Verfahren, keine Zahl.
@nicht-modelliert 20006757/p1/abs3: Kontrollplan der Bundeskellereiinspektion: Zuständigkeit ohne Zahl.
@nicht-modelliert 20006757/p1/abs4: Parameterliste der analytischen Untersuchung: Untersuchungsumfang ohne Rechtsfolge im Modell.
@nicht-modelliert 20006757/p2: Österreichischer Landwein: Kontrolle, Stichproben und Kontrollplan, keine Zahl.
@nicht-modelliert 20006757/p3: Wein ohne geschützte Ursprungsbezeichnung mit Rebsorten- oder Jahrgangsbezeichnung: Zertifizierung und Betriebsnummer, keine Frist.
@nicht-modelliert 20006757/p4: Analyse und Parameterlisten bei Verkehrsfähigkeit und Sturm: Untersuchungsumfang ohne Rechtsfolge im Modell.
@nicht-modelliert 20006757/p5/abs1: Nationales Vorverfahren, Antrag des Nationalen Weinkomitees: Verfahren ohne Zahl.
@nicht-modelliert 20006757/p5/abs2: Prüfung des Schutzantrags durch den Bundesminister: Verfahren ohne Zahl.
@nicht-modelliert 20006757/p5/abs3: Veröffentlichung des Schutzantrags in der Fachpublikation: Beginn der Frist steht im Modell als Eingabe.
@nicht-modelliert 20006757/p5/abs5: Veröffentlichung des einzigen Dokuments: keine Frist, keine Zahl.
-/

namespace AustrianLawLean.WeinGKontrollV.Kontrolle

open AustrianLawLean.Grundlagen
open AustrianLawLean.WeinGFormularV.Formblaetter (Ausgang fristAusgangAb)

/-- Fassung der Verordnung für § 5 Abs 4: seit 30. April 2010. -/
def fassungBeginn : Datum := ⟨2010, 4, 30⟩

/-- Fassung des § 1 Abs 4 bis 6 (Brennwert): seit 17. September 2024. -/
def brennwertFassungBeginn : Datum := ⟨2024, 9, 17⟩

/-- Weinsorten, nach denen § 1 Abs 5 und 6 unterscheiden: die Bezeichnungen „DAC“, „Qualitätswein“, „Kabinettswein“,
    „Prädikatswein“ und „DAC-Prädikatswein“ (Abs 5 und 6); `sonstige` ist jede andere Bezeichnung. -/
inductive Sorte where
  | dac
  | qualitaetswein
  | kabinettswein
  | praedikatswein
  | dacPraedikatswein
  | sonstige
  deriving DecidableEq, Repr

/-- Brennwert je Liter in kJ nach § 1 Abs 5 Satz 1 (Alkohol mal 29, Gesamtzucker mal 17, titrierbare Gesamtsäure mal 13,
    zuckersäurefreier Extrakt mal 4,2). Eingaben in g/l, exakt gerechnet (Lesart, siehe Kopf). -/
def brennwertKjJeLiter (alkohol zucker saeure extrakt : Rat) : Rat :=
  29 * alkohol + 17 * zucker + 13 * saeure + (21 / 5) * extrakt

/-- Brennwert je 100 ml in kcal: ein Zehntel des Wertes je Liter (§ 1 Abs 5 Satz 2), kJ in kcal mit 0,239 (Satz 3). -/
def brennwertKcalJe100ml (alkohol zucker saeure extrakt : Rat) : Rat :=
  brennwertKjJeLiter alkohol zucker saeure extrakt / 10 * (239 / 1000)

/-- @key 20006757/p1/abs5
    @key 20006757/p1/abs6
    Brennwert je 100 ml in kcal nach § 1 Abs 5 für DAC, Qualitätswein und Kabinettswein, ab dem Fassungsbeginn
    17. September 2024. Für Prädikatswein (Abs 6) gibt es keine Formel im Text: `none`. Davor `none` (Fassung nicht gelesen). -/
def brennwertAm (stichtag : Datum) (sorte : Sorte) (alkohol zucker saeure extrakt : Rat) : Option Rat :=
  if stichtag.gueltig && Datum.le brennwertFassungBeginn stichtag then
    match sorte with
    | .dac | .qualitaetswein | .kabinettswein => some (brennwertKcalJe100ml alkohol zucker saeure extrakt)
    | _ => none
  else none

/-- **Satz (Prädikatswein ohne Formel):** Für Prädikatswein und DAC-Prädikatswein ergibt der Brennwert nach diesem Modell kein
    Ergebnis, weil § 1 Abs 5 diese Sorten nicht nennt und Abs 6 keine Formel angibt. -/
theorem brennwert_praedikat_ohne_formel (stichtag : Datum) (alkohol zucker saeure extrakt : Rat) :
    brennwertAm stichtag .praedikatswein alkohol zucker saeure extrakt = none ∧
    brennwertAm stichtag .dacPraedikatswein alkohol zucker saeure extrakt = none := by
  unfold brennwertAm
  constructor <;> split <;> rfl

/-- Beispiel (Qualitätswein ab 17. September 2024): 100 g/l Alkohol, 2 g/l Gesamtzucker, 6 g/l Säure und 20 g/l Extrakt ergeben
    3096 kJ je Liter, also 309,6 kJ je 100 ml und 73,9944 kcal je 100 ml. -/
example : brennwertAm ⟨2025, 1, 1⟩ .qualitaetswein 100 2 6 20 = some (92493 / 1250) := by
  decide +kernel

/-- Beispiel (Stichtag): dieselbe Kabinettswein-Rechnung ist am 16. September 2024 noch `none`, am 17. September 2024 ein Wert. -/
example : brennwertAm ⟨2024, 9, 16⟩ .kabinettswein 100 2 6 20 = none ∧
    (brennwertAm ⟨2024, 9, 17⟩ .kabinettswein 100 2 6 20).isSome = true := by
  decide +kernel

/-- Frist für den Einspruch gegen einen Schutzantrag: zwei Monate ab dem Erscheinungstag (§ 5 Abs 4). -/
def einspruchFrist (erscheinen : Datum) : Datum := Datum.plusMonate erscheinen 2

/-- @key 20006757/p5/abs4
    Ausgang des Einspruchs: `rechtzeitig` bis zum Fristende, `offen` am Werktagsrand, sonst `verspaetet`. `offen` auch bei
    Eingang vor dem Erscheinen, vor dem Fassungsbeginn 30. April 2010 und bei einer 2020 berührten Frist. -/
def einspruchAusgang (erscheinen eingang : Datum) : Ausgang :=
  if Datum.lt eingang erscheinen then .offen
  else if Datum.le ⟨2020, 3, 22⟩ eingang && Datum.le erscheinen ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (einspruchFrist erscheinen)
      && Datum.le eingang (Datum.plusTage (einspruchFrist erscheinen) 100) then .offen
  else fristAusgangAb fassungBeginn (einspruchFrist erscheinen) eingang

/-- Beispiel (§ 5 Abs 4): Erscheinen am 1. März 2027. Das Fristende ist der 1. Mai 2027, ein Samstag, und der nächste Werktag der
    3. Mai 2027. Am 3. Mai `offen`, am 4. Mai `verspaetet`. -/
example : einspruchAusgang ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = .rechtzeitig ∧
    einspruchAusgang ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = .offen ∧
    einspruchAusgang ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ = .verspaetet := by
  decide +kernel

end AustrianLawLean.WeinGKontrollV.Kontrolle
