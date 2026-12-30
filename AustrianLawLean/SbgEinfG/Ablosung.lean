import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Einforstung.Gemeinsam

/-!
# Salzburg, Salzburger Einforstungsrechtegesetz: Brennholz, Gegenleistung, Zustimmung, Ablösung in Geld und Vorausbezug (§§ 8, 10, 28, 32, 40)

Salzburger Einforstungsrechtegesetz (Gesetzesnummer `10000517`), Wortlaut aus dem RIS, in Kraft am 30. Dezember 2026.

Fassungen (Dokumentnummern aus dem RIS-Text): § 8 `LSB40021542` (seit 1. Dezember 2018), § 10 `LSB40003536` (seit 1. März 2002),
§ 28 `LSB40008767` (seit 1. Oktober 2007), § 32 `LSB12006005` (seit 26. September 1986), § 40 `LSB40008772` (seit 1. Oktober 2007).

Wortlaut (Auszug, wörtlich aus dem RIS):

* § 8 Abs 1 Satz 1: „wobei 1,68 Raummeter Brennholz einem Festmeter Nadelnutzholz mit mindestens 18 cm Zopfstärke gleichzuhalten sind.“
  Satz 2: „sind 1,79 Raummeter Brennholz einem Festmeter Nadelnutzholz gleichzuhalten.“ (lang ausgeformtes Rundholz im Festmaß)
* § 8 Abs 2: „Eine Umrechnung ist nur dann unzulässig, wenn die Regulierungsurkunde ausdrücklich bestimmt, dass bei Fehlen des
  für Brennholzzwecke in erster Linie zu verwendenden urkundlich bestimmten Sortiments der Abgang durch höherwertiges Holz zu
  decken ist.“
* § 10 Satz 1: „daß ein Kreuzer österreichischer Währung 9 Cent gleichzustellen ist.“ Satz 3: „Der Jahresbetrag der Gegenleistung
  ist mit dem gemäß § 33 Abs. 2 geltenden Zinsfuß zu kapitalisieren.“
* § 28 Abs 3 Satz 1: „Die Zustimmung des Berechtigten zur Ablösung ist erforderlich, wenn die in Geld abzugeltende Differenz den
  halben Wert der abzulösenden Nutzungsrechte übersteigt.“ Satz 2: „Die Zustimmung des Verpflichteten ist erforderlich, wenn der
  Wert der abzutretenden Grundflächen das Zweifache des Wertes der abzulösenden Nutzungsrechte übersteigt.“
* § 28 Abs 4 Satz 2: „Die Zustimmung des Berechtigten zur Einlösung ist erforderlich, wenn der Wert der einzulösenden Restfläche
  ein Viertel des Wertes der abzulösenden Nutzungsrechte übersteigt.“
* § 32 Abs 1: „Die Ablösung der Nutzungsrechte in Geld ist nur dann zulässig, wenn und insoweit:“ danach die Ziffern 1 bis 3 mit
  dem Schlussteil „oder“ vor Ziffer 3.
* § 40 Abs 1 Satz 4: „Der Vorausbezug kann einem neuen Eigentümer der berechtigten Liegenschaft nur dann entgegengehalten werden,
  wenn der Vorausbezug für einen zehn Jahre nicht übersteigenden Zeitraum geleistet oder der Agrarbehörde angezeigt worden ist.“

## Geltungsbeginn

Das Modell antwortet nur für Stichtage ab dem Beginn der modellierten Fassung: § 8 ab 1. Dezember 2018, § 10 ab 1. März 2002,
§ 28 und § 40 ab 1. Oktober 2007, § 32 ab 26. September 1986 (die Fassung ist seit der Wiederverlautbarung unverändert). Für
frühere Stichtage antwortet es `none` (Brennholz: `offen`). Die älteren Fassungen sind nicht verglichen. Nach § 59 Abs 6
Salzburg gelten Umrechnungsschlüssel aus Vereinbarungen vor der Novelle LGBl Nr 81/2018 nicht mehr; das Modell rechnet mit dem
Schlüssel des Gesetzes und nicht mit einer Vereinbarung.

## Rechtsprechung

Suche im RIS am 30. Dezember 2026 (Justiz, VwGH, VfGH und LVwG nach dem Gesetzesnamen und den Paragraphen 8, 10, 28, 32, 40).
Treffer, die die modellierten Sätze betreffen:

* VwGH Ra 2014/07/0062 (28. Mai 2015, ECLI:AT:VWGH:2015:RA2014070062.L02) zu § 8: der Gerichtshof beschreibt die Umrechnung als
  »zwei Raummeter Brennholz entsprechen einem Festmeter Nadelnutzholz« nach den Erläuterungen zur Novelle LGBl 59/1986. Das ist
  eine Aussage zur Fassung von 1986. Lesart: Der geltende Wortlaut (1,68 Raummeter) geht vor; die Formel ist keine Rechtsfolge des
  heutigen Textes und wird nicht übernommen.
* VwGH 2000/07/0092 (21. Februar 2002, ECLI:AT:VWGH:2002:2000070092.X03) zu § 40 Abs 1: Vorausbezug ist das Ansprechen eines
  Bedarfsholzes vor dem Zeitpunkt seiner Fälligkeit. Das bestätigt nur den Begriff; der Zeitraum von zehn Jahren wird dort nicht
  entschieden.
* VwGH 2012/07/0222 (26. Juni 2012, ECLI:AT:VWGH:2012:2010070222) und VwGH 2007/07/0132 (20. Mai 2009) betreffen den
  Elementarholzbezug (§ 45), nicht die modellierten Paragraphen.

Zu § 10 gibt es in den gelesenen Treffern keinen Rechtssatz. Zu § 28 und § 32 Abs 1 nennt die Trefferliste im Verzeichnis (`INDEX.md`) weitere
Entscheidungen (VwGH 98/07/0081 zu § 28 Abs 3 und § 32 Abs 1 Z 2, 96/07/0126 und 2006/07/0042 zu § 32 Abs 1, Ra 2022/07/0016 zu § 32 Abs 1 Z 2).
Ihr Text ist nicht gelesen und nicht ausgewertet; bis dahin bleiben die Lesarten unten Lesarten.

## Annahmen

* Brennholz wird in ganzen Festmetern gerechnet (Eingabe); der Text nennt keine Rundung, deshalb gibt es keine Bruchteile. Die
  Voraussetzungen „nicht gedeckt werden kann“ (§ 8 Abs 1) und „Nadelnutzholz mit mindestens 18 cm Zopfstärke“ sind Eingaben, die das Modell nicht prüft.
* Das Ergebnis der Umrechnung steht in Hundertsteln Raummeter (168 je Festmeter, 179 bei lang ausgeformtem Holz). Ein Umrechnungsschlüssel
  aus einer Vereinbarung ist nicht Gegenstand des Modells.
* Die Werte für § 28 sind Eingaben in Cent: festgestellt durch die Behörde, im Modell nicht berechnet.
* Der Zinsfuß ist eine Eingabe (in Zehntelprozent), weil das Gesetz nur auf den „gemäß § 33 Abs. 2 geltenden Zinsfuß“ verweist.
* Bei § 32 Abs 1 ist eine Ablösung in Geld nur dann „zulässig“, wenn ein Grund vorliegt; das Modell sagt nur, ob einer
  vorliegt, nicht ob die Ablösung zulässig ist. Dazu gehören die Genehmigung (§ 53) und die Zustimmungen aus § 28 Abs 3.
* Der Vorausbezug ist in Monaten eingegeben. Die Zählung (vollendete Monate) ist eine Annahme: der Text nennt keine Zählweise.
  Der Vergleich „übersteigen“ ist streng: genau zehn Jahre (120 Monate) sind nicht mehr als zehn Jahre.
* `angezeigt` ist eine Wertung: `ja`, wenn die Anzeige nach § 40 Abs 1 Satz 2 erfolgt ist; `nein`, wenn sie fehlt; `offen`, wenn
  nicht bekannt.

## Befunde

* **Umrechnung: Die Langform liefert mehr Raummeter.** Der Schlüssel 1,79 (lang ausgeformt, Festmaß) gibt bei jedem Festmeter mehr
  Raummeter als 1,68 (`brennholz_lang_mehr`).
* **Unzulässig ist die Umrechnung nur bei ausdrücklicher Bestimmung.** Ohne sie gibt es keine Umrechnung-Ausnahme (`brennholzSbg`,
  Wert `ausgeschlossen` nur bei `ausdruecklich = true`).
* **Die Gegenleistung wird in Cent umgerechnet**: ein Kreuzer gilt als neun Cent. Zusammen mit der Kapitalisierung bei vier Prozent
  ergibt das das 225-fache des Kreuzerbetrags (`gegenleistung_vier_prozent`).
* **Zustimmungen sind Schwellen ohne Rundung.** Die Zustimmung des Berechtigten folgt aus einer Differenz über dem halben Wert, die des
  Verpflichteten aus einer Grundfläche über dem Zweifachen; die Einlösung beim Verpflichteten aus einem Viertel (`zustimmungBerechtigterSbg` usw.).
* **Eine Ablösung in Geld ist nie „ja“ nach diesem Modell:** die drei Gründe des § 32 Abs 1 sind notwendige Bedingungen
  (`abloesungInGeld_nie_ja`).
* **Über zehn Jahre kann der Vorausbezug einem neuen Eigentümer nur entgegengehalten werden, wenn er angezeigt ist.** Die Anzeige ist im
  Modell die einzige Möglichkeit, den Satz zu erfüllen (`vorausbezugEntgegenhaltbar`).

## Nicht modelliert

* § 1 bis § 7, § 8a, § 9, § 11 bis § 27, § 29 bis § 31, § 33 bis § 39 sowie § 41 bis § 59: Ergänzungsregulierung, Gebühren,
  Verwendung, Holzbezug, Gewerbeholz, Verfahren, Behörden und Übergangsbestimmungen. Die Übergangsbestimmungen zu § 8 (§ 59 Abs 6) sind
  im Geltungsbeginn genannt; § 59 Abs 3 wendet § 40 Abs 1 und § 53 Abs 1 auf Vorausbezüge an, die seit 1. Jänner 2003 angezeigt worden sind; das Modell setzt voraus, dass der Vorausbezug nach dem Geltungsbeginn vereinbart wurde (Annahme). Die übrigen Absätze des § 59 betreffen Verfahren und Inkrafttreten.
* § 8 Abs 1 bis 3 im Einzelnen: Abs 3 (Brennholz außerhalb des Einforstungswaldes, Einvernehmen) ist eine Befugnis ohne Zahl.
* § 10 Satz 2 (Ablösung auf Antrag) und § 35: die Ablösung der Gegenleistung nach § 33 Abs 2 ist ein Verfahren ohne Zahl.
* § 28 Abs 1 und 2 (Feststellung des Wertes, Bewertung der Grundflächen) und § 28 Abs 4 Satz 1 (Einlösung ohne Zahl).
* § 32 Abs 1 „insoweit“ (teilweise Ablösung) und § 32 Abs 2 (Holz statt Geld): nicht modelliert.
* § 40 Abs 1 Satz 1 (Zulässigkeit des Vorausbezugs) und Satz 2 und 3 (Anzeige und ihr Inhalt), § 40 Abs 2 bis 4 (Nachbezug bis zu drei
  Wirtschaftsdezennien: die Länge eines Wirtschaftsdezenniums steht nicht im Gesetz).
* § 5 Abs 4 und 5 (Verfall der Gebühr nach 20 Jahren): eine Frist ab einem Datum, die hier nicht gerechnet wird.
* § 14 (Preis, Antrag nach zehn Jahren; in der Steiermark § 16 als Lesart modelliert): der Bezugspunkt der Zehnjahresfrist steht nicht im Gesetz.
* § 45 und § 46 (Elementarholzbezug): Meldefristen (ein Monat) und das Erlöschen zum Ende des Kalenderjahres.
* § 54 Abs 1 (Geldstrafe bis 2.200 Euro): ein Strafrahmen, der nach dem Verwaltungsstrafrecht zu prüfen ist.
* § 50b (Umweltverträglichkeitserklärung): Verfahren, mit Fristen von vier und sechs Wochen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 10, 28, 32 und 40 Salzburger Einforstungsrechtegesetz: Brennholz, Gegenleistung, Zustimmung, Ablösung in Geld, Vorausbezug | `brennholz_lang_mehr`, `gegenleistung_vier_prozent`

namespace AustrianLawLean.SbgEinfG.Ablosung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Einforstung (Zustimmung)

/-- § 8 Abs 1 und 2 gelten in der Fassung seit 1. Dezember 2018 (LGBl Nr 81/2018). Davor antwortet das Modell nicht (`offen`). -/
def modellBeginnBrennholz : Datum := ⟨2018, 12, 1⟩

/-- § 10 Satz 1 und 3 gelten seit 1. März 2002 (LGBl Nr 14/2002). -/
def modellBeginnGegenleistung : Datum := ⟨2002, 3, 1⟩

/-- § 28 Abs 3 und 4 gelten seit 1. Oktober 2007 (LGBl Nr 71/2007). -/
def modellBeginnAblosung : Datum := ⟨2007, 10, 1⟩

/-- § 32 Abs 1 gilt seit der Wiederverlautbarung 1986. -/
def modellBeginnAbloesungInGeld : Datum := ⟨1986, 9, 26⟩

/-- § 40 Abs 1 gilt seit 1. Oktober 2007 (LGBl Nr 71/2007). -/
def modellBeginnVorausbezug : Datum := ⟨2007, 10, 1⟩

/-- Das Ergebnis der Brennholzumrechnung: Raummeter in Hundertsteln, `ausgeschlossen` oder `offen` (Fassung nicht geprüft). -/
inductive Brennholzumrechnung where
  | raummeter (hundertstel : Nat)
  | ausgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- Raummeter in Hundertsteln je Festmeter: 168 (1,68) nach § 8 Abs 1 Satz 1, 179 (1,79) nach Satz 2 bei lang ausgeformtem
Rundholz im Festmaß. @key p8/abs1/satz1 @key p8/abs1/satz2 -/
def hundertstelJeFestmeter (lang : Bool) : Nat := if lang then 179 else 168

/-- § 8 Abs 1 und 2: Umrechnung von `festmeter` ganzen Festmetern in Raummeter (Hundertstel). Nur wenn die Urkunde ausdrücklich
bestimmt, dass bei Fehlen des Sortiments das höherwertige Holz den Abgang decken muss (`ausdruecklich`), ist die Umrechnung
unzulässig (`ausgeschlossen`). Vor dem Geltungsbeginn `offen`.
@key p8/abs1 @key p8/abs2
@nicht-modelliert p8/abs3: Anweisung des Brennholzes außerhalb des Einforstungswaldes und das Einvernehmen; keine Zahl. -/
def brennholzSbg (stichtag : Datum) (festmeter : Nat) (lang ausdruecklich : Bool) : Brennholzumrechnung :=
  if Datum.le modellBeginnBrennholz stichtag then
    if ausdruecklich then .ausgeschlossen else .raummeter (festmeter * hundertstelJeFestmeter lang)
  else .offen

/-- Lang ausgeformtes Holz im Festmaß ergibt für jeden Festmeter nicht weniger Raummeter als die Grundform (1,79 gegen 1,68; für jeden Festmeter mehr). Das Modell
prüft nicht, ob Holz lang ausgeformt ist; es nimmt die Eingabe `lang` als gegeben. -/
theorem brennholz_lang_mehr (f : Nat) :
    f * hundertstelJeFestmeter false ≤ f * hundertstelJeFestmeter true := by
  show f * 168 ≤ f * 179
  omega

/-- Ein Festmeter ergibt nach dem Gesetz 168 Hundertstel Raummeter. -/
example : brennholzSbg ⟨2024, 1, 1⟩ 1 false false = .raummeter 168 := by decide

/-- Zehn Festmeter lang ausgeformt: 17,90 Raummeter. -/
example : brennholzSbg ⟨2024, 1, 1⟩ 10 true false = .raummeter 1790 := by decide

/-- Ausdrücklich bestimmt: keine Umrechnung. -/
example : brennholzSbg ⟨2024, 1, 1⟩ 10 false true = .ausgeschlossen := by decide

/-- Gegenleistung in Cent: ein Kreuzer gilt als 9 Cent (§ 10 Satz 1). Vor dem 1. März 2002 `none`.
@key p10/t1/satz1
@nicht-modelliert p10/t1/satz2: Ablösung der Gegenleistung auf Antrag; ein Verfahren, keine Zahl. -/
def gegenleistungCent (stichtag : Datum) (kreuzer : Nat) : Option Nat :=
  if Datum.le modellBeginnGegenleistung stichtag then some (kreuzer * 9) else none

/-- Kapital einer Gegenleistung: der Jahresbetrag in Cent wird mit dem Zinsfuß kapitalisiert (§ 10 Satz 3; der Zinsfuß ist eine Eingabe
in Zehntelprozent). `none`, wenn die Fassung nicht gilt oder die Division nicht aufgeht.
@key p10/t1/satz3 -/
def gegenleistungKapital (stichtag : Datum) (kreuzer zinsZehntel : Nat) : Option Nat :=
  match gegenleistungCent stichtag kreuzer with
  | some c => AustrianLawLean.Einforstung.kapital c zinsZehntel
  | none => none

/-- Bei vier Prozent ist das Kapital einer Gegenleistung von `k` Kreuzern das 225-fache von `k`
(9 Cent je Kreuzer, dann das 25-fache des Jahresbetrags). Nicht-leer: `gegenleistungKapital` ergibt 2 250 Cent für zehn Kreuzer. -/
theorem gegenleistung_vier_prozent (s : Datum) (k : Nat) (hs : Datum.le modellBeginnGegenleistung s = true) :
    gegenleistungKapital s k 40 = some (k * 9 * 25) := by
  unfold gegenleistungKapital gegenleistungCent
  simp only [hs, ↓reduceIte]
  exact AustrianLawLean.Einforstung.kapital_vier_prozent (k * 9)

example : gegenleistungCent ⟨2024, 1, 1⟩ 10 = some 90 := by decide
example : gegenleistungKapital ⟨2024, 1, 1⟩ 10 40 = some 2250 := by decide
example : gegenleistungCent ⟨2001, 1, 1⟩ 10 = none := by decide

/-- Zustimmung des Berechtigten zur Ablösung (§ 28 Abs 3 Satz 1). `none` vor dem Geltungsbeginn.
@key p28/abs3/satz1 -/
def zustimmungBerechtigterSbg (stichtag : Datum) (differenz wert : Nat) : Option Zustimmung :=
  if Datum.le modellBeginnAblosung stichtag then
    some (AustrianLawLean.Einforstung.zustimmungBerechtigter differenz wert)
  else none

/-- Zustimmung des Verpflichteten zur Ablösung (§ 28 Abs 3 Satz 2). `none` vor dem Geltungsbeginn.
@key p28/abs3/satz2 -/
def zustimmungVerpflichteterSbg (stichtag : Datum) (abgetreten wert : Nat) : Option Zustimmung :=
  if Datum.le modellBeginnAblosung stichtag then
    some (AustrianLawLean.Einforstung.zustimmungVerpflichteter abgetreten wert)
  else none

/-- Zustimmung des Berechtigten zur Einlösung der Restfläche (§ 28 Abs 4 Satz 2): erforderlich, wenn der Wert der Restfläche ein
Viertel des Wertes der abzulösenden Rechte übersteigt, also `wert < 4 * rest`.
@key p28/abs4/satz2
@nicht-modelliert p28/abs4/satz1: Verlangen des Verpflichteten auf Einlösung, wenn keine ordentliche Bewirtschaftung mehr möglich ist; Feststellung im Verfahren. -/
def zustimmungEinloesungSbg (stichtag : Datum) (rest wert : Nat) : Option Zustimmung :=
  if Datum.le modellBeginnAblosung stichtag then
    some (if wert < 4 * rest then Zustimmung.erforderlich else Zustimmung.nichtGeregelt)
  else none

/-- § 28 Abs 1 und 2: Feststellung des Wertes der abzutretenden Grundflächen und ihre Bewertung; Eingaben, keine Zahl im Gesetz.
@nicht-modelliert p28/abs1: Werte sind Eingaben.
@nicht-modelliert p28/abs2: Bewertung der Grundflächen nach Nutzungsmöglichkeiten; Wertung ohne Maßstab in Zahlen. -/
theorem zustimmung_berechtigter_sbg_beispiel :
    zustimmungBerechtigterSbg ⟨2010, 1, 1⟩ 50 100 = some Zustimmung.nichtGeregelt := by decide

/-- Der Verpflichtete muss zustimmen, wenn die Grundfläche mehr als das Zweifache wert ist: 300 000 Euro gegen 100 000 Euro. -/
example : zustimmungVerpflichteterSbg ⟨2024, 1, 1⟩ 30000000 10000000 = some Zustimmung.erforderlich := by decide

/-- Ablösung in Geld: die drei Gründe des § 32 Abs 1 (Punkt 1 mit der Ausnahme für unverschuldete Ursachen, in `a` eingetragen).
Notwendige Bedingungen; Ergebnis `none` vor dem Geltungsbeginn.
@key p32/abs1 -/
def abloesungInGeldSbg (stichtag : Datum) (a b c : Wertung) : Option Wertung :=
  if Datum.le modellBeginnAbloesungInGeld stichtag then
    some (AustrianLawLean.Einforstung.zulaessigkeitInGeld a b c)
  else none

/-- Nie `ja`: auch wenn ein Grund vorliegt, ist die Ablösung nach diesem Modell nicht als zulässig festgestellt. -/
theorem abloesungInGeld_nie_ja (s : Datum) (a b c : Wertung) : abloesungInGeldSbg s a b c ≠ some .ja := by
  unfold abloesungInGeldSbg
  split
  · intro h
    exact AustrianLawLean.Einforstung.zulaessigkeit_nie_ja a b c (Option.some.inj h)
  · intro h
    cases h

/-- Die Ablösung ist nicht zulässig, wenn keiner der drei Gründe vorliegt. -/
example : abloesungInGeldSbg ⟨2010, 1, 1⟩ .nein .nein .nein = some .nein := by decide

/-- Vorausbezug über zehn Jahre hinaus (mehr als 120 Monate): dem neuen Eigentümer steht er nur entgegen, wenn er angezeigt ist.
`nein`: der Vorausbezug kann dem neuen Eigentümer nicht entgegengehalten werden; `offen`: die Bedingung ist erfüllt oder nicht bekannt.
Die Zeit ist in Monaten eingegeben. Ein Vorausbezug bis zehn Jahre (120 Monate) ist immer `offen`.
@key p40/abs1/satz4
@nicht-modelliert p40/abs1/satz1: Zulässigkeit des Vorausbezugs (Holzvorrat, andere Berechtigte, Restringierung); Eingaben ohne Zahl.
@nicht-modelliert p40/abs1/satz2: Anzeigepflicht bei mehr als zehn Jahren; im Modell nur die Tatsache der Anzeige (`angezeigt`).
@nicht-modelliert p40/abs1/satz3: Inhalt der Anzeige. -/
def vorausbezugEntgegenhaltbar (stichtag : Datum) (monate : Nat) (angezeigt : Wertung) : Option Wertung :=
  if Datum.le modellBeginnVorausbezug stichtag then
    some (if 120 < monate then (match angezeigt with | .nein => .nein | _ => .offen) else .offen)
  else none

example : vorausbezugEntgegenhaltbar ⟨2010, 1, 1⟩ 180 .nein = some .nein := by decide
example : vorausbezugEntgegenhaltbar ⟨2010, 1, 1⟩ 180 .ja = some .offen := by decide
example : vorausbezugEntgegenhaltbar ⟨2010, 1, 1⟩ 120 .nein = some .offen := by decide

-- § 40 Abs 2 bis 4 (Vorausbezug aus Bauholz, Nachbezug bis zu drei Wirtschaftsdezennien): nicht modelliert, siehe Dateikopf.

end AustrianLawLean.SbgEinfG.Ablosung
