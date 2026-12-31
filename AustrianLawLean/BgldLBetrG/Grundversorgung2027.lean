import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Grundversorgungsgesetz (Bgld. GvG), Fassung ab 1. Jänner 2027

LGBl. Nr. 104/2026, ausgegeben am 29. Dezember 2026, gibt dem Bgld. Landesbetreuungsgesetz (LGBl. Nr. 42/2006) den neuen Titel und
ändert den Inhalt. Nach § 23 Abs 8 treten die neuen Bestimmungen mit dem der Kundmachung folgenden Monatsersten in Kraft, also am
1. Jänner 2027 (`LBG40029992`). Die Fassung bis 31. Dezember 2026 steht in `BgldLBetrG.Gesetz`. Fassung: RIS, Gesetzesnummer
20000587, abgefragt am 31. Dezember 2026. CC BY 4.0.

Zitate (wörtlich, Auszüge):
* **§ 3 Abs 1 Z 2 (LBG40029968):** „Fremde: Personen, die nicht Staatsangehörige eines Mitgliedstaates der Europäischen Union oder einer
  Vertragspartei des Europäischen Wirtschaftsraumes oder Schweizer Bürger sind;“
* **§ 3 Abs 2 Z 4 (LBG40029968):** „von der Fremdenpolizeibehörde über die Nichtabschiebbarkeit eine entsprechende Feststellung oder
  Mitteilung getroffen wurde, dass“ „die Nichtabschiebbarkeit von den Fremden schuldhaft herbeigeführt wurde“
* **§ 4 Abs 1 (LBG40029969):** „die ihren Hauptwohnsitz und ihren tatsächlichen Aufenthalt im Burgenland haben.“
* **§ 4 Abs 3 (LBG40029969):** „Die Grundversorgung ist nur Personen zu gewähren, deren regelmäßige Anwesenheit an der bekannten
  Aufenthaltsadresse glaubhaft gegeben ist oder welche die Änderung der Aufenthaltsadresse bekannt geben.“
* **§ 4 Abs 4 und 5 (LBG40029969):** „Die Unterstützung für Fremde, die angehalten werden, ruht für die Dauer der behördlichen oder
  gerichtlichen Anhaltung.“ „Die Unterstützung wird für die Dauer des Verlassens des Bundesgebietes ausgesetzt.“
* **§ 5 Abs 1 Z 2 (LBG40029970):** „unverzüglich, spätestens jedoch innerhalb von drei Werktagen ab Kenntnis schriftlich mitzuteilen;“
* **§ 6 Abs 1 Z 3 (LBG40029972):** „ausgenommen bei Unterbringung gemäß Z 1 lit. b“
* **§ 7 Abs 5 (LBG40029973):** „Besteht kein Anspruch auf Taschengeld können die laufenden Geldleistungen im Ausmaß von bis zu 20% und das
  Bekleidungsgeld einbehalten werden.“
* **§ 8 Abs 1 Z 4 (LBG40029974):** „einen Antrag auf internationalen Schutz gestellt haben und ohne Änderung der Sach- oder Rechtslage
  innerhalb von sechs Monaten nach rechtskräftigem Abschluss ihres früheren Asylverfahrens einen weiteren Antrag auf internationalen
  Schutz eingebracht haben,“
* **§ 8 Abs 7 (LBG40029974):** „die Angebote des Landes oder der Gemeinden zur Erbringung von gemeinnützigen Hilfstätigkeiten gemäß § 9
  Abs. 1 Z 2 zweimal verweigert haben, sind einzustellen.“
* **§ 10b Abs 3 (LBG40029982):** „Unbegleitete Minderjährige können ab dem vollendeten 16. Lebensjahr in organisierten Unterkünften für
  erwachsene Grundversorgungsbezieher untergebracht werden, wenn dies ihrem Wohl dient.“
* **§ 14 Abs 6 (LBG40029983):** „innerhalb einer angemessenen Frist, die mindestens drei Wochen ab Einlagen der Anfrage betragen muss“
* **§ 15 Abs 4 (LBG40029984):** „Eine Zuerkennung von Leistungen des täglichen Bedarfs (Unterkunft und Verpflegung) ist rückwirkend nicht
  möglich.“
* **§ 16 Abs 4 (LBG40029985):** „Gleiches gilt für die Verweigerung, die Kürzung oder den Entzug von Grundversorgungsleistungen.“
* **§ 17 Abs 1 (LBG40029986):** „von hilfs- und schutzbedürftigen Fremden im Sinne des § 3 Abs. 1 Z 3 und 4 lit. a,“
* **§ 18 (LBG40029987):** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 500
  Euro zu bestrafen.“ „Der Versuch ist strafbar.“
* **§ 22 Abs 2 und 3 (LBG40029991):** „Auf die im Zeitpunkt des Inkrafttretens dieses Gesetzes noch nicht rechtskräftig abgeschlossenen
  Verfahren auf Zuerkennung, Weitergewährung, Kürzung oder Entzug der Grundversorgungsleistungen sind die Bestimmungen dieses Gesetzes
  anzuwenden.“ „Für Verfahren über den Kostenersatz, die Rückerstattung, die Kürzung oder den Entzug betreffend Grundversorgungsleistungen,
  die sich auf Leistungen beziehen, die vor Inkrafttreten dieses Gesetzes gewährt worden sind, gelten die Bestimmungen des Bgld. LBetreuG“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Wortlaut ab 2027 gibt es keine Entscheidung (die Bestimmungen gelten noch nicht). Die am 28. Dezember 2026 abgefragten
Entscheidungen zum Bgld. LBetreuG stehen im Kopf von `BgldLBetrG.Gesetz`; sie betreffen frühere Fassungen.

## Geltungsbeginn

Die Funktionen mit Stichtag (Tag der Entscheidung, der Handlung oder der Kenntnis) antworten vor dem 1. Jänner 2027
`offen` bzw. `none`; bei der Strafbarkeit `nein`, weil das Bgld. LBetreuG keine Strafbestimmungen hatte (§ 1 Abs 1 VStG). Welches Recht
für Verfahren gilt, die am 1. Jänner 2027 anhängig sind, sagt `anwendbaresRecht` (§ 22). Ohne Stichtag rechnen `rueckerstattungPflicht`,
`einbehaltHoechstens` (nur für Leistungen ab 2027), `inSechsMonaten` und `auskunftsfristGenuegt`. Die Beträge und den Freibetrag
(Grundversorgungs-Verordnung) rechnet `BgldLBetrG.Grundversorgungsverordnung`.

Das RIS führt für die umnummerierten Paragraphen als Inkrafttretensdatum den 1. Dezember 2026. Kundgemacht ist das Gesetz erst am 29.
Dezember 2026, nach § 23 Abs 8 gilt es ab dem folgenden Monatsersten; das Modell folgt dem Gesetzestext.

## Befunde

* **Auch EWR und Schweiz sind keine „Fremden“ mehr (`nur_drittstaat`):** Die alte Fassung schloss nur Staatsangehörige der EU-Staaten aus
  (§ 2 Abs 4); die neue auch Staatsangehörige der EWR-Staaten und Schweizer Bürger (§ 3 Abs 1 Z 2).
* **Hauptwohnsitz und tatsächlicher Aufenthalt (`bgldlbetrg_wohnsitz_und_aufenthalt`):** Die alte Fassung ließ den Aufenthalt mangels Hauptwohnsitz
  genügen; die neue verlangt beides, außer bei Unterbringung oder Aufenthalt außerhalb des Burgenlandes nach § 4 Abs 1 Satz 2.
* **Verweis in § 8 Abs 1 Z 6 (Wortlautfrage):** Z 6 nennt „Hilfstätigkeiten gemäß Abs. 6“; § 8 Abs 6 regelt die Verhältnismäßigkeit. Die
  Hilfstätigkeiten stehen in § 9 Abs 1 Z 2 und ihre zweimalige Verweigerung in § 8 Abs 7. Bis 31. Dezember 2026 stand diese Regel in § 5a
  Abs 6. Das Modell liest Z 6 als Verweigerung eines Angebots zu solchen Hilfstätigkeiten.
* **§ 12 Abs 1 nennt „§§ 10 und 11“:** Einen § 10 ohne Buchstaben hat die neue Fassung nicht (§§ 10a, 10b).
* **Negativ abgeschlossen und nicht abschiebbar (`lit_e_offen`):** Der Ausschluss nach § 3 Abs 2 Z 4 nennt nur lit c. Wer unter lit e fällt
  (Antrag rechtskräftig abgewiesen), fällt dem Wortlaut nach auch unter lit c (ohne Aufenthaltsrecht, nicht abschiebbar). Bei
  festgestellter Schuld antwortet das Modell `offen`.
* **Drei Werktage (`mitteilung_band`):** Ob der Samstag ein Werktag ist, sagt das Gesetz nicht. Das Modell rechnet beide Zählungen und
  verschiebt ein Ende am freien Tag nach § 33 Abs 2 AVG; dazwischen `offen`.
* **Vier Monate:** Der dem Beginn entsprechende Tag des vierten Monats zählt noch dazu (Lesart nach § 902 Abs 2 ABGB; Gegenlesart: er
  zählt nicht mehr).
* **Einverständnis und Kürzung (Wortlautfrage):** Gemeinnützige Hilfstätigkeiten nach § 9 Abs 1 Z 2 brauchen das Einverständnis; ihre
  Verweigerung ist dennoch ein Kürzungsgrund (§ 8 Abs 1 Z 6) und beim zweiten Mal ein Grund zur Einstellung (§ 8 Abs 7).
* **Sechs Monate (§ 8 Abs 1 Z 4):** Endet das Fenster an einem freien Tag, ist ein Antrag bis zum nächsten Werktag `offen`.
* **Kürzung und Entzug bei alten Leistungen (§ 22 Abs 2 und 3):** Beide Absätze nennen Verfahren über Kürzung und Entzug. Das Modell liest
  Abs 3 als die engere Regel: Geht es um Leistungen, die vor 2027 gewährt wurden, gilt das alte Gesetz (Lesart).

**Annahmen:** Tatsachen sind Eingaben, Wertungen (hilfsbedürftig, aussichtslos, dem Wohl dienend) haben keine stille Voreinstellung.
Geldbeträge in Cent, der 20-Prozent-Anteil wird auf ganze Cent abgerundet (Lesart).

## Nicht modelliert

* §§ 1, 2 (Ziel, Sprache), § 3 Abs 1 Z 1, 5, 6, 8 bis 12 (Begriffe) außer wo eine Regel sie braucht.
* § 4 Abs 2 (Krankenhilfe) und Abs 6 (Erlöschen), § 6 (Umfang der Leistungen) außer dem Taschengeld, § 7 Abs 1 bis 3 (Anrechnung, Ausnahme
  Familienbeihilfe, Kostenersatz), § 4 Abs 7 (Haftungserklärung), § 8 Abs 2 bis 5 außer den Regelvermutungen, § 12 Abs 3 (Freibetrag: die Höhe steht in der
  Grundversorgungs-Verordnung, gerechnet in `BgldLBetrG.Grundversorgungsverordnung`), § 9 (Beschäftigung), § 10a (besondere Bedürfnisse),
  § 10b Abs 1, 2, 4 und 5, § 11 (Massenflucht), § 12 (Kosten), § 13 Abs 1 bis 6 (Datenverarbeitung), § 14 Abs 1 bis 5 (Amtshilfe),
  § 15 Abs 1 bis 3 und 5, § 17 Abs 2, §§ 19 bis 21 (Befreiung, Verweise, Umsetzung).
* Bei § 18 die Verfolgungsverjährung (§ 31 VStG) und die Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5 Abs 1 Z 2, 7 Abs 4 und 5, 8 Abs 1 und 7, 10b Abs 3, 13 Abs 7, 14 Abs 6 und 7, 15 Abs 4, 16 Abs 3 und 4, 17, 18, 22 Bgld. GvG ab 2027 | `nur_drittstaat`, `bgldlbetrg_wohnsitz_und_aufenthalt`, `mitteilung_band`, `lit_e_offen`

namespace AustrianLawLean.BgldLBetrG.Grundversorgung2027

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Grundlagen

/-- § 23 Abs 8: Die neue Fassung gilt seit dem 1. Jänner 2027. -/
def inkraft : Datum := ⟨2027, 1, 1⟩

/-- Liegt der Stichtag vor dem Inkrafttreten? -/
def vorher (stichtag : Datum) : Bool := Datum.lt stichtag inkraft

/-! ## Wer schutzbedürftig ist (§ 3 Abs 1 Z 4) -/

/-- Die Gruppen des § 3 Abs 1 Z 4 lit a bis j (Tatsachen). -/
inductive Gruppe where
  /-- lit a: Antrag auf internationalen Schutz, noch nicht rechtskräftig und unanfechtbar erledigt. -/
  | antragOffen
  /-- lit b: Aufenthaltsrecht nach §§ 54a oder 57 Abs 1 Z 1 und 2 AsylG 2005 oder Verordnung nach § 62. -/
  | aufenthaltsrecht
  /-- lit c: ohne Aufenthaltsrecht, aus rechtlichen oder tatsächlichen Gründen nicht abschiebbar. -/
  | nichtAbschiebbar
  /-- lit d: nach §§ 4, 5 AsylG in Schubhaft, gelinderes Mittel oder Versorgung bis zur Außerlandesbringung. -/
  | schubhaftOderAusserlandesbringung
  /-- lit e: Antrag rechtskräftig abgewiesen, nicht abschiebbar. -/
  | abgewiesenNichtAbschiebbar
  /-- lit f: Aufenthaltstitel nach § 46a NAG, erteilt am `erteilt`; der Zusammenführende ist in Österreich als Flüchtling anerkannt
      (`ankerFluechtling`). -/
  | familiennachzug (erteilt : Datum) (ankerFluechtling : Bool)
  /-- lit g: subsidiärer Schutz nach Art 18 iVm Art 24 Statusverordnung. -/
  | subsidiaer
  /-- lit h: Flüchtlingseigenschaft nach Art 13 iVm Art 24 Statusverordnung, zuerkannt am `zuerkannt`. -/
  | fluechtling (zuerkannt : Datum)
  /-- lit i: Opfer von Straftaten im Zusammenhang mit Menschenhandel (gegenwärtig oder früher). -/
  | menschenhandel
  /-- lit j: aus der Ukraine vertriebene Drittstaatsangehörige mit gestatteter Durchreise. -/
  | ukraineDurchreise
  /-- Ein Schutzstatus nach dem AsylG 2005, nicht nach der Statusverordnung zuerkannt (lit g und h nennen nur diese). -/
  | statusNachAsylG
  /-- Keine der Gruppen. -/
  | keine
  deriving DecidableEq, Repr

/-- Liegt `tag` in den ersten vier Monaten nach `von`? (Lesart § 902 Abs 2 ABGB: der entsprechende Tag zählt noch.) -/
def ersteVierMonate (von tag : Datum) : Bool := Datum.le von tag && Datum.le tag (Datum.plusMonate von 4)

/-- § 3 Abs 1 Z 4: Gehört die Person am `tag` zu einer der Gruppen? Ein Status nur nach dem AsylG 2005 ist in lit g und h nicht genannt:
    `offen`. -/
def schutzbeduerftig (tag : Datum) (gruppe : Gruppe) : Wertung :=
  if vorher tag then offen else
  match gruppe with
  | .familiennachzug erteilt anker => ofBool (anker && ersteVierMonate erteilt tag)
  | .fluechtling zuerkannt => ofBool (ersteVierMonate zuerkannt tag)
  | .statusNachAsylG => offen
  | .keine => nein
  | _ => ja

/-- Grenze: Zuerkennung am 1. März 2027, der 1. Juli 2027 noch, der 2. Juli nicht mehr. -/
example : schutzbeduerftig ⟨2027, 7, 1⟩ (.fluechtling ⟨2027, 3, 1⟩) = ja ∧
    schutzbeduerftig ⟨2027, 7, 2⟩ (.fluechtling ⟨2027, 3, 1⟩) = nein ∧
    schutzbeduerftig ⟨2027, 2, 28⟩ (.fluechtling ⟨2027, 3, 1⟩) = nein ∧
    schutzbeduerftig ⟨2027, 4, 1⟩ (.familiennachzug ⟨2027, 3, 1⟩ false) = nein ∧
    schutzbeduerftig ⟨2027, 4, 1⟩ (.familiennachzug ⟨2027, 3, 1⟩ true) = ja ∧
    schutzbeduerftig ⟨2027, 4, 1⟩ .statusNachAsylG = offen ∧
    schutzbeduerftig ⟨2027, 1, 1⟩ .antragOffen = ja ∧ schutzbeduerftig ⟨2026, 12, 31⟩ .antragOffen = offen ∧
    schutzbeduerftig ⟨2026, 6, 1⟩ .keine = offen ∧ schutzbeduerftig ⟨2027, 1, 1⟩ .keine = nein := by decide

/-! ## Anspruch (§§ 3 und 4) -/

/-- Staatsangehörigkeit, soweit § 3 Abs 1 Z 2 sie unterscheidet. -/
inductive Staat where
  | eu | ewr | schweiz | drittstaat
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Falls am Stichtag. Jedes Feld ist eine Pflichtangabe. -/
structure Fall where
  staat : Staat
  gruppe : Gruppe
  /-- § 3 Abs 1 Z 3: Lebensbedarf nicht aus eigenen Mitteln oder von anderen gedeckt. -/
  hilfsbeduerftig : Wertung
  /-- § 3 Abs 1 Z 3 Satz 2: Ein anderer Staat, der Bund, ein anderes Land oder eine andere Stelle muss Grundversorgung oder Gleichartiges
      leisten. -/
  andereVerpflichtet : Wertung
  /-- § 3 Abs 2 Z 1. -/
  betreuungAnders : Bool
  /-- § 3 Abs 2 Z 2. -/
  zugewiesenAnders : Bool
  /-- § 3 Abs 2 Z 3. -/
  ohneZuweisung : Bool
  /-- § 3 Abs 2 Z 3 Halbsatz 2. -/
  vertriebenenVO : Bool
  /-- § 3 Abs 2 Z 4: Die Fremdenpolizeibehörde hat festgestellt, dass die Nichtabschiebbarkeit schuldhaft herbeigeführt wurde. -/
  schuldhaftFestgestellt : Wertung
  /-- § 4 Abs 1 Satz 1. -/
  hauptwohnsitz : Bool
  /-- § 4 Abs 1 Satz 1. -/
  aufenthalt : Bool
  /-- § 4 Abs 1 Satz 2: wegen Pflegebedürftigkeit im Rahmen der Kinder- und Jugendhilfe oder zur Ausbildung außerhalb des Landes. -/
  auswaertsAusnahme : Bool
  /-- § 4 Abs 3. -/
  anwesenheitOderMeldung : Wertung
  /-- § 4 Abs 4. -/
  angehalten : Bool
  /-- § 4 Abs 5. -/
  ausgereist : Bool
  /-- § 8 Abs 2 und 3: Wiederaufnahme nach mehr als einer Woche Abwesenheit ohne Angabe von Gründen. -/
  wiederaufnahmeNachEinerWoche : Bool
  /-- § 8 Abs 4: angebotenes Quartier trotz Belehrung und einmaliger Wiederholung abgelehnt. -/
  quartierZweimalAbgelehnt : Bool
  deriving DecidableEq

/-- Der Ausschluss, der aus den Tatsachen feststeht (§ 3 Abs 1 Z 2, Abs 2 Z 1 bis 3, § 4 Abs 1, 4 und 5). -/
def ausgeschlossen (f : Fall) : Bool :=
  decide (f.staat ≠ .drittstaat) || f.betreuungAnders || f.zugewiesenAnders || (f.ohneZuweisung && !f.vertriebenenVO)
    || !((f.hauptwohnsitz && f.aufenthalt) || f.auswaertsAusnahme) || f.angehalten || f.ausgereist

/-- § 3 Abs 2 Z 4: Schließt die schuldhafte Nichtabschiebbarkeit aus? Bei lit c nach dem Wortlaut, bei lit e `offen`, wenn festgestellt. -/
def schuldFrei (f : Fall) : Wertung :=
  match f.gruppe with
  | .nichtAbschiebbar => nicht f.schuldhaftFestgestellt
  | .abgewiesenNichtAbschiebbar => oder (nicht f.schuldhaftFestgestellt) offen
  | _ => ja

/-- §§ 3 und 4: Anspruch auf Grundversorgung am `tag`. Vor dem 1. Jänner 2027 `offen`. Das Ergebnis beschreibt den Zeitpunkt: Anhaltung
    und Ausreise lassen den Anspruch ruhen, sie beenden ihn nicht. -/
def anspruch (tag : Datum) (f : Fall) : Wertung :=
  if vorher tag then offen
  else if ausgeschlossen f then nein
  else und (schutzbeduerftig tag f.gruppe) (und f.hilfsbeduerftig (und (nicht f.andereVerpflichtet) (und f.anwesenheitOderMeldung
    (und (schuldFrei f) (if f.wiederaufnahmeNachEinerWoche || f.quartierZweimalAbgelehnt then offen else ja)))))

/-- Beispiel: Antrag auf internationalen Schutz, Drittstaat, im Burgenland. -/
def beispielFall : Fall :=
  { staat := .drittstaat, gruppe := .antragOffen, hilfsbeduerftig := ja, andereVerpflichtet := nein, betreuungAnders := false,
    zugewiesenAnders := false, ohneZuweisung := false, vertriebenenVO := false, schuldhaftFestgestellt := nein, hauptwohnsitz := true,
    aufenthalt := true, auswaertsAusnahme := false, anwesenheitOderMeldung := ja, angehalten := false, ausgereist := false,
    wiederaufnahmeNachEinerWoche := false, quartierZweimalAbgelehnt := false }

example : anspruch ⟨2027, 1, 1⟩ beispielFall = ja ∧ anspruch ⟨2026, 12, 31⟩ beispielFall = offen := by decide
example : anspruch ⟨2027, 1, 1⟩ { beispielFall with angehalten := true } = nein ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with ausgereist := true } = nein ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with andereVerpflichtet := ja } = nein ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with ohneZuweisung := true } = nein ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with ohneZuweisung := true, vertriebenenVO := true } = ja ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with betreuungAnders := true } = nein ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with zugewiesenAnders := true } = nein ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with wiederaufnahmeNachEinerWoche := true } = offen ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with quartierZweimalAbgelehnt := true } = offen := by decide
example : anspruch ⟨2027, 1, 1⟩ { beispielFall with gruppe := .nichtAbschiebbar, schuldhaftFestgestellt := ja } = nein ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with gruppe := .nichtAbschiebbar } = ja := by decide

/-- **Satz (nur Drittstaat):** Ein Anspruch besteht nie für Staatsangehörige der EU, eines EWR-Staates oder der Schweiz. -/
theorem nur_drittstaat (tag : Datum) (f : Fall) (ht : vorher tag = false) (h : f.staat ≠ .drittstaat) : anspruch tag f = nein := by
  simp [anspruch, ausgeschlossen, ht, h]

example : anspruch ⟨2027, 1, 1⟩ { beispielFall with staat := .ewr } = nein ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with staat := .schweiz } = nein ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with staat := .eu } = nein := by decide

/-- **Satz (Wohnsitz und Aufenthalt):** Fehlt der Hauptwohnsitz oder der tatsächliche Aufenthalt und greift die Ausnahme des § 4 Abs 1
    Satz 2 nicht, besteht kein Anspruch. -/
theorem bgldlbetrg_wohnsitz_und_aufenthalt (tag : Datum) (f : Fall) (ht : vorher tag = false) (ha : f.auswaertsAusnahme = false)
    (h : f.hauptwohnsitz = false ∨ f.aufenthalt = false) : anspruch tag f = nein := by
  rcases h with h | h <;> simp [anspruch, ausgeschlossen, ht, ha, h]

example : anspruch ⟨2027, 1, 1⟩ { beispielFall with hauptwohnsitz := false } = nein ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with aufenthalt := false, auswaertsAusnahme := true } = ja := by decide

/-- **Satz (lit e offen):** Wer unter lit e fällt, die Nichtabschiebbarkeit schuldhaft herbeigeführt hat und sonst alle Voraussetzungen
    erfüllt, bekommt ein `offen`, unter lit c ein `nein`. -/
theorem lit_e_offen :
    anspruch ⟨2027, 1, 1⟩ { beispielFall with gruppe := .abgewiesenNichtAbschiebbar, schuldhaftFestgestellt := ja } = offen ∧
    anspruch ⟨2027, 1, 1⟩ { beispielFall with gruppe := .nichtAbschiebbar, schuldhaftFestgestellt := ja } = nein := by decide

/-! ## Taschengeld (§ 6 Abs 1 Z 3), unbegleitete Minderjährige (§ 10b Abs 3) -/

/-- § 6 Abs 1 Z 3 (Lesart: die Ausnahme „bei Unterbringung gemäß Z 1 lit. b“, Privatquartier, gilt für beide Gruppen). -/
def taschengeld (tag : Datum) (organisiert unbegleitet privatquartier : Bool) : Wertung :=
  if vorher tag then offen else ofBool ((organisiert || unbegleitet) && !privatquartier)

example : taschengeld ⟨2027, 1, 1⟩ true false false = ja ∧ taschengeld ⟨2027, 1, 1⟩ false true true = nein ∧
    taschengeld ⟨2027, 1, 1⟩ false false false = nein ∧ taschengeld ⟨2026, 12, 31⟩ true false false = offen := by decide

/-- § 10b Abs 3: Darf ein unbegleiteter Minderjähriger in einer organisierten Unterkunft für Erwachsene untergebracht werden? Ab dem
    vollendeten 16. Lebensjahr, wenn es dem Wohl dient; ab der Volljährigkeit ist er kein unbegleiteter Minderjähriger mehr (`none`). -/
def erwachsenenQuartier (tag geburt : Datum) (dientDemWohl : Wertung) : Option Wertung :=
  if vorher tag || Datum.le (Datum.plusJahre geburt 18) tag then none
  else some (und (ofBool (Datum.le (Datum.plusJahre geburt 16) tag)) dientDemWohl)

/-- Grenzen: am 16. Geburtstag ja, am Vortag nein, am 18. Geburtstag keine Antwort. -/
example : erwachsenenQuartier ⟨2027, 3, 1⟩ ⟨2011, 3, 1⟩ ja = some ja ∧ erwachsenenQuartier ⟨2027, 2, 28⟩ ⟨2011, 3, 1⟩ ja = some nein ∧
    erwachsenenQuartier ⟨2029, 3, 1⟩ ⟨2011, 3, 1⟩ ja = none ∧ erwachsenenQuartier ⟨2027, 3, 1⟩ ⟨2011, 3, 1⟩ nein = some nein := by decide

/-! ## Mitteilungspflicht: drei Werktage (§ 5 Abs 1 Z 2) -/

/-- Ein Werktag: nicht Sonntag, kein Feiertag nach dem ARG; der Samstag nur, wenn `samstag`. -/
def istWerktag (samstag : Bool) (d : Datum) : Bool :=
  decide (Datum.wochentag d < (if samstag then 6 else 5)) && !ARG.Feiertage.istFeiertag d

/-- Der nächste Werktag nach `d` (höchstens `n` Tage weiter). -/
def naechsterWerktag (samstag : Bool) : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d =>
    let m := Datum.plusTage d 1
    if istWerktag samstag m then m else naechsterWerktag samstag n m

/-- Der dritte Werktag nach der Kenntnis. -/
def dritterWerktag (samstag : Bool) (kenntnis : Datum) : Datum :=
  let w := naechsterWerktag samstag 10
  w (w (w kenntnis))

/-- Das späteste vertretbare Ende: ohne den Samstag gezählt und nach § 33 Abs 2 AVG verschoben. -/
def mitteilungsEndeSpaet (kenntnis : Datum) : Datum := Grundlagen.Fristende.fristendeAvg33 (dritterWerktag false kenntnis)

/-- § 5 Abs 1 Z 2: Ist die Mitteilung am Tag `mitteilung` rechtzeitig? Das Gesetz verlangt „unverzüglich“; die drei Werktage sind nur die
    äußerste Grenze, darum ist ein Tag innerhalb der Grenze `offen` und ein Tag danach `nein`. `none`: Kenntnis vor 2027 oder Mitteilung
    vor der Kenntnis. -/
def mitteilungRechtzeitig (kenntnis mitteilung : Datum) : Option Wertung :=
  if vorher kenntnis || Datum.lt mitteilung kenntnis then none
  else some (if Datum.lt (mitteilungsEndeSpaet kenntnis) mitteilung then nein else offen)

/-- § 5 Abs 1 Z 2: Ist die äußerste Grenze eingehalten? `ja` bis zum früheren Ende (Samstag als Werktag, unverschoben: Gegenlesart, dass
    § 33 Abs 2 AVG auf diese Pflicht nicht passt), `nein` nach dem späteren, dazwischen `offen`. -/
def inDreiWerktagen (kenntnis mitteilung : Datum) : Option Wertung :=
  if vorher kenntnis || Datum.lt mitteilung kenntnis then none
  else some (if Datum.le mitteilung (dritterWerktag true kenntnis) then ja
    else if Datum.lt (mitteilungsEndeSpaet kenntnis) mitteilung then nein else offen)

/-- Kenntnis am Mittwoch, 13. Jänner 2027: Mit Samstag ist der dritte Werktag der 16., ohne Samstag Montag, der 18. -/
example : inDreiWerktagen ⟨2027, 1, 13⟩ ⟨2027, 1, 16⟩ = some ja ∧ inDreiWerktagen ⟨2027, 1, 13⟩ ⟨2027, 1, 18⟩ = some offen ∧
    inDreiWerktagen ⟨2027, 1, 13⟩ ⟨2027, 1, 19⟩ = some nein := by
  decide +kernel

/-- **Satz (Band):** Kenntnis am Donnerstag, 14. Jänner 2027: Mit dem Samstag als Werktag endet die Grenze am Montag, 18., ohne ihn am
    Dienstag, 19.; der 19. ist `offen`, der 20. zu spät. -/
theorem mitteilung_band :
    inDreiWerktagen ⟨2027, 1, 14⟩ ⟨2027, 1, 18⟩ = some ja ∧ inDreiWerktagen ⟨2027, 1, 14⟩ ⟨2027, 1, 19⟩ = some offen ∧
    inDreiWerktagen ⟨2027, 1, 14⟩ ⟨2027, 1, 20⟩ = some nein := by
  decide +kernel

example : mitteilungRechtzeitig ⟨2027, 1, 14⟩ ⟨2027, 1, 15⟩ = some offen ∧
    mitteilungRechtzeitig ⟨2027, 1, 14⟩ ⟨2027, 1, 20⟩ = some nein ∧
    mitteilungRechtzeitig ⟨2027, 1, 14⟩ ⟨2027, 1, 13⟩ = none ∧ inDreiWerktagen ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ = none := by
  decide +kernel

/-! ## Kürzung, Entzug, Einstellung (§ 8) -/

/-- § 8 Abs 1 Z 1 bis 8. Wertungen und Tatsachen sind Eingaben. -/
inductive Grund where
  /-- Z 1: Gewalt, Drohung, grobe oder wiederholte Gefährdung der Ordnung, wiederholt ungebührliches Verhalten, § 38a SPG. -/
  | verhalten (liegtVor : Wertung)
  /-- Z 2: gerichtliche Verurteilung wegen einer Tat, die ein Ausschließungsgrund nach Art 14 Abs 1 lit e Statusverordnung sein kann. -/
  | verurteilung (liegtVor : Wertung)
  /-- Z 3: keine Mitwirkung an Identität oder Hilfsbedürftigkeit, im Asylverfahren verweigert oder erheblich erschwert. -/
  | mitwirkung (verweigert : Wertung)
  /-- Z 4: weiterer Antrag `antrag` nach rechtskräftigem Abschluss `abschluss` des früheren Verfahrens, ohne Änderung der Sach- oder
      Rechtslage. -/
  | folgeantrag (abschluss antrag : Datum) (ohneAenderung : Wertung)
  /-- Z 5: `tage` nicht im zugewiesenen Quartier, oder dort nicht regelmäßig. -/
  | abwesenheit (tage : Nat) (nichtRegelmaessig : Wertung)
  /-- Z 6: Angebot zu gemeinnützigen Hilfstätigkeiten verweigert (zum Verweis „gemäß Abs. 6“ siehe Befunde). -/
  | hilfstaetigkeit (verweigert : Bool)
  /-- Z 7: obligatorische Integrationsmaßnahme ohne berücksichtigungswürdigen Grund versäumt. -/
  | integration (versaeumt : Wertung)
  /-- Z 8: Mittel verschwiegen und dadurch zu Unrecht in der Grundversorgung. -/
  | verschwiegen (liegtVor : Wertung)

/-- § 8 Abs 1 Z 4: Fällt `antrag` in die sechs Monate nach `abschluss`? Endet das Fenster an einem freien Tag, ist der Weg bis zum
    nächsten Werktag `offen`. -/
def inSechsMonaten (abschluss antrag : Datum) : Wertung :=
  if Datum.lt antrag abschluss then nein
  else if Datum.le antrag (Datum.plusMonate abschluss 6) then ja
  else if Datum.le antrag (Grundlagen.Fristende.fristendeAvg33 (Datum.plusMonate abschluss 6)) then offen
  else nein

/-- § 8 Abs 1: Liegt ein Grund vor, die Leistungen zu kürzen oder zu entziehen? Vor 2027 `offen`. -/
def grundLiegtVor (tag : Datum) (g : Grund) : Wertung :=
  if vorher tag then offen else
  match g with
  | .verhalten w | .verurteilung w | .mitwirkung w | .integration w | .verschwiegen w => w
  | .folgeantrag abschluss antrag unveraendert => und (inSechsMonaten abschluss antrag) unveraendert
  | .abwesenheit tage n => oder (ofBool (decide (tage > 3))) n
  | .hilfstaetigkeit v => ofBool v

/-- § 8 Abs 1 und 6: Darf gekürzt oder entzogen werden („können“)? Nur nach Parteiengehör, verhältnismäßig und unter Wahrung der
    medizinischen Notversorgung und eines angemessenen Lebensstandards. Sind alle Voraussetzungen erfüllt, steht die Befugnis im
    Ermessen. -/
def kuerzungZulaessig (tag : Datum) (g : Grund) (parteiengehoer : Bool) (verhaeltnismaessig mindestversorgung : Wertung) : Wertung :=
  if vorher tag then offen else
  und (grundLiegtVor tag g) (und (ofBool parteiengehoer) (und verhaeltnismaessig mindestversorgung))

example : grundLiegtVor ⟨2027, 1, 1⟩ (.abwesenheit 3 nein) = nein ∧ grundLiegtVor ⟨2027, 1, 1⟩ (.abwesenheit 4 nein) = ja ∧
    grundLiegtVor ⟨2027, 1, 1⟩ (.abwesenheit 1 ja) = ja ∧ grundLiegtVor ⟨2026, 12, 31⟩ (.abwesenheit 4 nein) = offen ∧
    kuerzungZulaessig ⟨2027, 1, 1⟩ (.verhalten ja) true ja ja = ja ∧
    kuerzungZulaessig ⟨2027, 1, 1⟩ (.verhalten ja) false ja ja = nein ∧
    kuerzungZulaessig ⟨2027, 1, 1⟩ (.verhalten ja) true ja nein = nein := by decide

/-- Abschluss am 1. Februar 2027: Der 1. August 2027 ist ein Sonntag. Der Antrag an diesem Tag zählt, einer am Montag ist `offen`, ab
    Dienstag nicht mehr. -/
example : inSechsMonaten ⟨2027, 2, 1⟩ ⟨2027, 8, 1⟩ = ja ∧ inSechsMonaten ⟨2027, 2, 1⟩ ⟨2027, 8, 2⟩ = offen ∧
    inSechsMonaten ⟨2027, 2, 1⟩ ⟨2027, 8, 3⟩ = nein ∧ inSechsMonaten ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ = nein := by decide +kernel

/-- § 8 Abs 7: Muss eingestellt werden? Für Fremde nach § 3 Abs 1 Z 4 lit a, die Angebote zu Hilfstätigkeiten nach § 9 Abs 1 Z 2
    zweimal verweigert haben; Abs 6 gilt sinngemäß (`abs6Gewahrt` steht für die Art der Einstellung). -/
def einstellungPflicht (tag : Datum) (gruppe : Gruppe) (verweigerungen : Nat) (abs6Gewahrt : Wertung) : Wertung :=
  if vorher tag then offen else und (ofBool (decide (gruppe = .antragOffen) && decide (verweigerungen ≥ 2))) abs6Gewahrt

example : einstellungPflicht ⟨2027, 1, 1⟩ .antragOffen 2 ja = ja ∧ einstellungPflicht ⟨2027, 1, 1⟩ .antragOffen 1 ja = nein ∧
    einstellungPflicht ⟨2027, 1, 1⟩ .subsidiaer 2 ja = nein ∧ einstellungPflicht ⟨2026, 12, 31⟩ .antragOffen 2 ja = offen := by decide

/-! ## Rückerstattung und Einbehalt (§ 7 Abs 4 und 5) -/

/-- § 7 Abs 4: Ist die Rückerstattung geschuldet? Nachträglich bekannt gewordenes hinreichendes Einkommen oder Vermögen, ein Bezug zu
    Unrecht (Pflichtverletzung, unwahre Angaben und Verschweigen sind nur Beispiele: „insbesondere“) oder die Person musste erkennen, dass
    die Leistung nicht gebührte. Nur für Leistungen ab 2027; für frühere gilt das alte Gesetz (§ 22 Abs 3, `anwendbaresRecht`). -/
def rueckerstattungPflicht (mittelNachtraeglich zuUnrechtBezogen musstenErkennen : Wertung) : Wertung :=
  oder mittelNachtraeglich (oder zuUnrechtBezogen musstenErkennen)

example : rueckerstattungPflicht nein nein nein = nein ∧ rueckerstattungPflicht nein ja nein = ja ∧
    rueckerstattungPflicht offen nein nein = offen := by decide

/-- § 7 Abs 5: Höchstbetrag des Einbehalts eines Monats in Cent. Mit Anspruch auf Taschengeld Taschen- und Bekleidungsgeld, ohne ihn
    20 % der laufenden Geldleistungen und das Bekleidungsgeld; nie mehr als die offene Schuld. Beträge, die es im jeweiligen Fall nicht
    gibt, sind null. Nur für Leistungen ab 2027 (§ 22 Abs 3). -/
def einbehaltHoechstens (taschengeldAnspruch : Bool) (schuld taschengeld bekleidungsgeld laufend : Nat) : Nat :=
  min schuld (if taschengeldAnspruch then taschengeld + bekleidungsgeld else laufend * 20 / 100 + bekleidungsgeld)

/-- **Satz (nie über die Schuld, ausgewiesen):** Folgt unmittelbar aus dem `min` der Definition. -/
theorem einbehalt_nie_ueber_schuld (a : Bool) (s t b l : Nat) : einbehaltHoechstens a s t b l ≤ s :=
  Nat.min_le_left _ _

/-- Beispiel: Schuld 1 000 Euro, ohne Taschengeld, laufende Leistung 300,04 Euro, Bekleidungsgeld 15 Euro: höchstens 75 Euro. -/
example : einbehaltHoechstens false 100000 0 1500 30004 = 7500 ∧ einbehaltHoechstens true 100000 4000 1500 30004 = 5500 ∧
    einbehaltHoechstens true 2000 4000 1500 0 = 2000 := by decide

/-! ## Antrag, Bescheid, Rechtsvertretung (§§ 15 bis 17) -/

/-- Die Leistung, um die es bei einer rückwirkenden Zuerkennung geht. -/
inductive Leistung where
  | unterkunftOderVerpflegung | krankenversicherungsbeitrag | sonstige
  deriving DecidableEq

/-- § 15 Abs 4: Ist eine rückwirkende Zuerkennung ausgeschlossen? Für Unterkunft und Verpflegung immer (`ja`). Die rückwirkende Zahlung
    von Krankenversicherungsbeiträgen „setzt voraus“, dass nachgewiesen ist, dass die Voraussetzungen schon vorher vorlagen und ein
    früherer Antrag nicht zumutbar war; fehlt eines, ist sie ausgeschlossen, sonst steht sie nicht schon fest (`offen`). Zu anderen
    Leistungen schweigt der Absatz: `offen`. -/
def rueckwirkendAusgeschlossen (tag : Datum) (leistung : Leistung) (nachgewiesen unzumutbar : Wertung) : Wertung :=
  if vorher tag then offen else
  match leistung with
  | .unterkunftOderVerpflegung => ja
  | .krankenversicherungsbeitrag => oder (nicht (und nachgewiesen unzumutbar)) offen
  | .sonstige => offen

example : rueckwirkendAusgeschlossen ⟨2027, 1, 1⟩ .unterkunftOderVerpflegung ja ja = ja ∧
    rueckwirkendAusgeschlossen ⟨2027, 1, 1⟩ .krankenversicherungsbeitrag ja ja = offen ∧
    rueckwirkendAusgeschlossen ⟨2027, 1, 1⟩ .krankenversicherungsbeitrag nein ja = ja ∧
    rueckwirkendAusgeschlossen ⟨2027, 1, 1⟩ .sonstige nein nein = offen := by decide

/-- § 16 Abs 3 und 4: Ist ein Bescheid zu erlassen? Jedenfalls bei Verweigerung, Kürzung oder Entzug und bei einer nicht gewährten
    weitergehenden Maßnahme; bei antragsgemäßer Bewilligung nur auf Verlangen. -/
def bescheidPflicht (tag : Datum) (verweigertGekuerztEntzogen zusatzNichtGewaehrt antragsgemaess verlangt : Bool) : Wertung :=
  if vorher tag then offen
  else if verweigertGekuerztEntzogen || zusatzNichtGewaehrt then ja
  else if antragsgemaess then ofBool verlangt else offen

example : bescheidPflicht ⟨2027, 1, 1⟩ false false true false = nein ∧ bescheidPflicht ⟨2027, 1, 1⟩ true false false false = ja ∧
    bescheidPflicht ⟨2027, 1, 1⟩ false true true false = ja ∧ bescheidPflicht ⟨2027, 1, 1⟩ false false true true = ja ∧
    bescheidPflicht ⟨2027, 1, 1⟩ false false false false = offen := by decide

/-- § 17 Abs 1: Unentgeltliche Rechtsberatung und -vertretung bei einem Rechtsmittel gegen einen Bescheid. Lesart: „§ 3 Abs. 1 Z 3 und 4
    lit. a“ verlangt Hilfsbedürftigkeit (Z 3) und offenen Antrag (lit a). -/
def rechtsvertretung (tag : Datum) (gruppe : Gruppe) (hilfsbeduerftig : Wertung) (gegenBescheid ohneMittel : Bool)
    (aussichtslos : Wertung) (vorgesehen : Bool) : Wertung :=
  if vorher tag then offen
  else und (ofBool (decide (gruppe = .antragOffen) && gegenBescheid && ohneMittel && vorgesehen))
    (und hilfsbeduerftig (nicht aussichtslos))

example : rechtsvertretung ⟨2027, 1, 1⟩ .antragOffen ja true true nein true = ja ∧
    rechtsvertretung ⟨2027, 1, 1⟩ .antragOffen ja true true offen true = offen ∧
    rechtsvertretung ⟨2027, 1, 1⟩ .subsidiaer ja true true nein true = nein := by decide

/-! ## Strafen (§ 18), Frist für Auskünfte (§ 14 Abs 6 und 7), Löschung (§ 13 Abs 7) -/

/-- § 18 Abs 1 Z 1 bis 4. -/
inductive Tat where
  /-- Z 1: Mitwirkungs- oder Auskunftspflicht (§ 5, § 14 Abs 6 und 7) nicht oder nicht rechtzeitig erfüllt. -/
  | pflichtVersaeumt
  /-- Z 2: Leistungen durch unwahre oder unvollständige Angaben oder Verschweigen erlangt; nur vorsätzlich. -/
  | erschlichen (vorsaetzlich : Wertung)
  /-- Z 3: organisierte Unterkunft unbefugt betreten oder sich dort aufhalten. -/
  | unbefugt
  /-- Z 4: Ordnung in der Unterkunft durch grobe oder wiederholte Verstöße gegen die Hausordnung gefährdet. -/
  | hausordnung

/-- § 18: Ist die Tat vom Tag `tattag` nach diesem Gesetz strafbar? Vor 2027 `nein`: Das Bgld. LBetreuG hatte keine Strafbestimmungen.
    `gerichtlich`: Die Tat bildet eine gerichtlich strafbare Handlung (etwa Betrug); dann tritt die Verwaltungsübertretung zurück (§ 22
    Abs 1 VStG, Annahme: § 18 bestimmt nichts anderes). Verschulden ist vorausgesetzt (§ 5 VStG), bei Z 2 Vorsatz. -/
def strafbar (tattag : Datum) (gerichtlich : Wertung) (t : Tat) : Wertung :=
  if vorher tattag then nein else
  und (nicht gerichtlich) (match t with
    | .erschlichen v => v
    | _ => ja)

/-- § 18 Abs 1: Höchste Geldstrafe in Cent. -/
def hoechststrafeCent : Nat := 50000

example : strafbar ⟨2027, 1, 1⟩ nein .unbefugt = ja ∧ strafbar ⟨2026, 12, 31⟩ nein .unbefugt = nein ∧
    strafbar ⟨2027, 1, 1⟩ nein (.erschlichen nein) = nein ∧ strafbar ⟨2027, 1, 1⟩ ja (.erschlichen ja) = nein ∧
    strafbar ⟨2027, 1, 1⟩ nein .pflichtVersaeumt = ja ∧ strafbar ⟨2027, 1, 1⟩ nein .hausordnung = ja ∧
    hoechststrafeCent = 50000 := by decide

/-- § 14 Abs 6 und 7: Genügt die für die Auskunft von Dienstgebern und Prekariumsgebern gesetzte Frist? Kürzer als drei Wochen nicht
    (`nein`); eine längere ist nicht schon angemessen (`offen`). -/
def auskunftsfristGenuegt (eingelangt fristende : Datum) : Wertung :=
  if Datum.lt fristende (Datum.plusTage eingelangt 21) then nein else offen

/-- Eingelangt am 4. Jänner 2027: Der 24. ist zu früh, der 25. ist nicht schon deshalb angemessen. -/
example : auskunftsfristGenuegt ⟨2027, 1, 4⟩ ⟨2027, 1, 24⟩ = nein ∧ auskunftsfristGenuegt ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = offen := by
  decide +kernel

/-- § 13 Abs 7: Sind die Daten zu löschen? Längstens zwei Jahre nach Ende des Bezugs sind sie aufzubewahren, außer sie werden in
    anhängigen Verfahren oder für Rechtsansprüche gebraucht oder besondere Bestimmungen gelten. -/
def datenZuLoeschen (tag bezugsende : Datum) (gebraucht besondereRegel : Bool) : Wertung :=
  if vorher tag then offen
  else if gebraucht || besondereRegel then offen
  else if Datum.lt (Datum.plusJahre bezugsende 2) tag then ja else offen

example : datenZuLoeschen ⟨2029, 3, 2⟩ ⟨2027, 3, 1⟩ false false = ja ∧ datenZuLoeschen ⟨2029, 3, 1⟩ ⟨2027, 3, 1⟩ false false = offen ∧
    datenZuLoeschen ⟨2030, 1, 1⟩ ⟨2027, 3, 1⟩ true false = offen := by decide

/-! ## Übergang (§ 22) -/

/-- Art des Verfahrens. -/
inductive Verfahren where
  | zuerkennung | weitergewaehrung | kostenersatz | rueckerstattung | kuerzung | entzug
  deriving DecidableEq, Repr

/-- Welches Gesetz gilt. -/
inductive Recht where
  | bgldLBetreuG | bgldGvG
  deriving DecidableEq, Repr

/-- § 22 Abs 2 und 3: Recht für ein Verfahren, das am 1. Jänner 2027 noch nicht rechtskräftig abgeschlossen ist oder danach beginnt.
    `alteLeistungen`: Das Verfahren bezieht sich auf Leistungen, die vor dem 1. Jänner 2027 gewährt wurden. Lesart: Abs 3 geht bei Kürzung
    und Entzug dem Abs 2 vor; die Zuerkennung und Weitergewährung richten sich nach dem neuen Gesetz. -/
def anwendbaresRecht (v : Verfahren) (alteLeistungen : Bool) : Recht :=
  match v with
  | .zuerkennung | .weitergewaehrung => .bgldGvG
  | _ => if alteLeistungen then .bgldLBetreuG else .bgldGvG

example : anwendbaresRecht .rueckerstattung true = .bgldLBetreuG ∧ anwendbaresRecht .kuerzung true = .bgldLBetreuG ∧
    anwendbaresRecht .kuerzung false = .bgldGvG ∧ anwendbaresRecht .zuerkennung true = .bgldGvG ∧
    anwendbaresRecht .weitergewaehrung true = .bgldGvG := by decide

/-- § 22 Abs 1: Bleibt ein beim Inkrafttreten erlassener Bescheid am `tag` aufrecht? Bis zum Ablauf seiner Frist; nennt er keine,
    sagt das Gesetz nichts (`offen`). -/
def alterBescheidAufrecht (tag : Datum) (befristetBis : Option Datum) : Wertung :=
  if vorher tag then offen else
  match befristetBis with
  | none => offen
  | some bis => ofBool (Datum.le tag bis)

example : alterBescheidAufrecht ⟨2027, 6, 30⟩ (some ⟨2027, 6, 30⟩) = ja ∧ alterBescheidAufrecht ⟨2027, 7, 1⟩ (some ⟨2027, 6, 30⟩) = nein ∧
    alterBescheidAufrecht ⟨2027, 7, 1⟩ none = offen ∧ alterBescheidAufrecht ⟨2027, 1, 1⟩ (some ⟨2027, 1, 1⟩) = ja ∧
    alterBescheidAufrecht ⟨2026, 12, 31⟩ (some ⟨2027, 6, 30⟩) = offen := by decide

end AustrianLawLean.BgldLBetrG.Grundversorgung2027
