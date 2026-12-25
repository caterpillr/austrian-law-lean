import AustrianLawLean.TKG.Vertrag
import AustrianLawLean.TKG.Entgelt
import AustrianLawLean.TKG.Wechsel

/-!
# Fall 4.7: Der Handyvertrag mit Preiserhöhung

## Sachverhalt

Lena hat im Dezember 2025 bei einem Mobilfunkanbieter einen Vertrag für Handy und mobiles Internet
abgeschlossen: Mindestvertragsdauer 24 Monate, Monatsentgelt 35 Euro. Das Handy (unverbindlicher
Verkaufspreis 800 Euro) hat sie ohne Anzahlung bekommen; Raten oder einen reduzierten Kaufpreis hat sie
nicht bezahlt. Angeboten hat ihr der Anbieter nur die Variante mit 24 Monaten. Am 4. Dezember 2026,
im zwölften Monat, schreibt der Anbieter, das Monatsentgelt steige ab 1. Februar 2027. Lena will
kündigen. Außerdem hat sie in der Rechnung für November ein Abo eines Drittanbieters (90 Euro)
bestritten und den Einspruch der Regulierungsbehörde zur Kenntnis gebracht; auch die Rechnung für Oktober (Entgelte für Dienste von Drittanbietern)
hat sie bestritten. Der Anbieter droht ihr mit der Sperre: Mahnung per E-Mail mit sieben Tagen Nachfrist.
Im Sommer 2027 zieht Lena in ein Dorf, in dem der Anbieter keinen Anschluss anbietet, und will ihre
Nummer zu einem anderen Anbieter mitnehmen.

War die Bindung von 24 Monaten und das einzige Angebot erlaubt? Darf der Anbieter so erhöhen, und was
passiert, wenn Lena kündigt und das Handy behält? Was ist mit dem Einspruch, der Sperre und der Mahnung?
Was gilt beim Umzug und bei der Rufnummernmitnahme?

## Was der Fall zeigt

Der Fall führt durch die drei Module des Pakets zum Telekommunikationsgesetz 2021 (TKG 2021, Vertrag,
Entgelt, Wechsel) und vergleicht sie mit dem Stromvertrag (ElWG, Fall 3.5) und dem Konsumentenschutz
(KSchG, Fall 4.6).

* **Bindung und Angebot (`bindung_und_angebot`):** Die Mindestvertragsdauer von 24 Monaten ist
  zulässig (§ 135 Abs 1 Satz 1), 25 wären es nicht. Dass der Anbieter nur die 24-Monats-Variante
  anbietet, verstößt aber gegen Abs 1 Satz 2: Jedem Verbraucher ist je Dienst auch ein Vertrag mit
  höchstens zwölf Monaten anzubieten. Der Stromkunde könnte bei gleicher Bindung nach § 24 ElWG spätestens zum Ende des
  ersten Vertragsjahres ordentlich kündigen (`bindung_laenger_als_elwg` im Modul `TKG.Vertrag`).
* **Erhöhung mit zu kurzer Frist (`erhoehung`):** Die Mitteilung am 4. Dezember für den 1. Februar liegt
  nur einen vollen Monat davor; § 135 Abs 8 verlangt drei Monate. Wirkt die Erhöhung erst ab 1. April
  2027, passt die Frist. Lena hat in beiden Fällen das Recht auf Kündigung nach Abs 12, weil die Erhöhung
  nicht ausschließlich begünstigt und nicht rein administrativ ist (Abs 8, 9).
* **Kündigung und Abschlag (`kuendigung_und_abschlag`):** Der Abschlag ist nur geschuldet, wenn Lena das
  Handy behält. Wirkt die Kündigung im 14. Monat (1. Februar 2027, Inkrafttreten der Erhöhung), beträgt der Abschlag
  300 Euro: 90 vH des Verkaufspreises (720 Euro) minus Abschreibung von 14 24stel (420 Euro). Gibt sie das Handy
  zurück, schuldet sie keinen Abschlag. Zugleich zeigt `abschlag_sprung_nach_monat_sechs`, dass nach
  einer Lesart des Abs 13 der Abschlag nach dem sechsten Monat zunächst steigen kann (360 gegen
  510 Euro); ob das gewollt ist, ist offen.
* **Einspruch bei der Regulierungsbehörde (`einspruch`):** Die Fälligkeit des bestrittenen Betrags ist
  aufgeschoben; der Anbieter kann höchstens den Durchschnitt der letzten drei Abrechnungsperioden
  (hier 40 Euro) sofort fällig stellen (§ 145 Abs 2). Der Aufschub endet drei Monate nach der Antwort
  des Anbieters, wenn kein Schlichtungsantrag nach § 205 gestellt wird. Weil Lena Entgelte für Drittanbieterdienste in zwei
  aufeinanderfolgenden Rechnungsperioden bestritten hat, darf der Anbieter den Anschluss für Dienste von Drittanbietern
  sperren (§ 142 Abs 2).
* **Die Mahnung (`mahnung_und_sperre`):** Sieben Tage Nachfrist sind zu kurz (§ 143 verlangt zwei
  Wochen); mit 14 Tagen genügte eine Mahnung, anders als im Strom, wo § 34 ElWG zwei Mahnungen
  verlangt (`tkg_eine_mahnung_elwg_zwei`). Der Zugang zu Notrufen bliebe in jedem Fall offen.
* **Umzug und Nummer (`umzug_und_nummer`):** Bietet der Anbieter am neuen Wohnsitz den Dienst nicht an,
  kann Lena mit zwei Monaten Frist zum Ende eines Kalendermonats kündigen (§ 135 Abs 11). Die Nummer
  wird binnen eines Arbeitstags aktiviert, der Dienst darf nicht länger unterbrochen sein; beantragt sie
  die Mitnahme innerhalb eines Monats nach Vertragsende, wird sie übertragen (§ 119).
* **Unternehmen (`unternehmen`):** Hätte Lena den Vertrag für ihre große GmbH abgeschlossen, griffe
  § 135 Abs 1 nicht (anders bei Kleinstunternehmen, Abs 4).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: TKG 2021
§ 118 (`NOR40238576`), § 119 (`NOR40238577`), § 129 (`NOR40238587`), § 135 (`NOR40238593`), § 138
(`NOR40238596`), § 142 (`NOR40238600`), § 143 (`NOR40238601`), § 145 (`NOR40238603`); zum Vergleich
ElWG § 24 und § 34 (Module `ElWG.Lieferung`, `ElWG.Versorgung`) und KSchG § 15 (`KSchG.Wiederkehrend`).

## Nicht modelliert

* Die Lehrfrage, ob die Erhöhung angemessen ist, und ob eine vertragliche Preisanpassungsklausel nach
  § 6 KSchG wirksam wäre; Wertsicherung, Rundung des Kaufpreises, UVP-Veröffentlichung (§ 135 Abs 16).
* Die Restlaufzeit für den Abschlag in Tagen (der Fall rechnet sie in vollen Monaten), das Ende der Schlichtung, das
  Verhältnis der Rufnummernübertragung zur Mindestvertragsdauer.
* Die Rechtsfolgen der Verstöße (Teilnichtigkeit, Schadenersatz, Aufsichtsverfahren nach § 184).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.7: Handyvertrag mit Preiserhöhung (§§ 118, 119, 135, 142, 143, 145 TKG 2021) | `bindung_und_angebot`, `erhoehung`, `kuendigung_und_abschlag`, `einspruch`, `mahnung_und_sperre`, `umzug_und_nummer`

namespace AustrianLawLean.Faelle.Handyvertrag

open TKG

/-- Lena als Verbraucherin. -/
def lena : Vertrag.Endnutzer := {}

/-- Das Handy: unverbindlicher Verkaufspreis 800 Euro, nichts geleistet. -/
def handy : Vertrag.Endgeraet := ⟨80000, 0⟩

/-- Teil 1: 24 Monate sind zulässig, 25 nicht; der Anbieter bietet nur die Variante mit 24 Monaten an,
    ein Vertrag mit höchstens zwölf Monaten fehlt (§ 135 Abs 1 Satz 2). -/
theorem bindung_und_angebot :
    Vertrag.mindestdauer .sonstiger lena 24 = .zulaessig ∧
    Vertrag.mindestdauer .sonstiger lena 25 = .unzulaessig ∧
    Vertrag.kurzangebotVorhanden [24] = false ∧
    Vertrag.kurzangebotVorhanden [24, 12] = true := by
  decide

/-- Teil 2: Mitteilung am 4. Dezember für den 1. Februar: nur ein voller Monat Vorlauf, zu kurz; für den
    1. April drei volle Monate: genügt. Lena darf in beiden Fällen kündigen (nicht ausschließlich
    begünstigend, nicht administrativ), bei einer rein administrativen Änderung nicht. -/
theorem erhoehung :
    Vertrag.mitteilungRechtzeitig 1 = false ∧
    Vertrag.mitteilungRechtzeitig 3 = true ∧
    Vertrag.kuendigungBeiAenderung .sonstiger lena false false = true ∧
    Vertrag.kuendigungBeiAenderung .sonstiger lena false true = false := by
  decide

/-- Teil 3: Kündigung zum 1. Februar 2027 (14 Monate nach Vertragsabschluss im Dezember 2025): Ausgangswert
    720 Euro, Abschreibung 420 Euro, Abschlag 300 Euro (Restentgelte 10 mal 35 Euro = 350 Euro sind
    höher); ohne behaltenes Handy kein Abschlag. Der Abschlag im 14. Monat liegt unter dem im
    siebenten (510 Euro). -/
theorem kuendigung_und_abschlag :
    Vertrag.ausgangswert handy = 72000 ∧
    Vertrag.abschlag .sonstiger true handy 24 14 3500 = 30000 ∧
    Vertrag.abschlag .sonstiger false handy 24 14 3500 = 0 ∧
    Vertrag.abschlag .sonstiger true handy 24 7 3500 = 51000 ∧
    Vertrag.abschlag .sonstiger true handy 24 14 3500 ≤
      Vertrag.abschlag .sonstiger true handy 24 7 3500 := by
  decide

/-- Teil 4: Bestritten sind 90 Euro, der Durchschnitt der letzten drei Abrechnungsperioden beträgt
    40 Euro: Mit Aufschub sind 40 Euro sofort fällig. Zwei Monate nach der Antwort des Anbieters besteht
    der Aufschub, nach vier ohne Schlichtungsantrag nicht, mit rechtzeitigem Antrag schon. Zwei
    bestrittene Rechnungsperioden berechtigen zur Drittanbietersperre, eine nicht. -/
theorem einspruch :
    Entgelt.sofortFaelligCent true 9000 4000 = 4000 ∧
    Entgelt.aufschubBesteht (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2027, 3, 10⟩ ⟨2027, 5, 10⟩ none = .ja ∧
    Entgelt.aufschubBesteht (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2027, 3, 10⟩ ⟨2027, 7, 12⟩ none = .nein ∧
    Entgelt.aufschubBesteht (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2027, 3, 10⟩ ⟨2027, 7, 12⟩ (some ⟨2027, 5, 10⟩) = .ja ∧
    Entgelt.drittanbietersperreRecht 2 = true ∧
    Entgelt.drittanbietersperreRecht 1 = false := by
  decide

/-- Die Mahnung des Anbieters: Androhung, sieben Tage Nachfrist, erfolglos. -/
def mahnung : Entgelt.Mahnung := { mitAndrohung := true, nachfristTage := 7, erfolglos := true }

/-- Teil 5: Sieben Tage sind zu kurz (§ 143), mit 14 Tagen genügte die Mahnung und die gänzliche Sperre
    wäre mit Vertragsgrundlage zulässig, ein Bearbeitungsentgelt dürfte vereinbart werden; der Zugang
    zu Notrufen darf nie unterbrochen werden. -/
theorem mahnung_und_sperre :
    Entgelt.mahnmaengel mahnung = [.nachfristZuKurz] ∧
    Entgelt.sperreZulaessig mahnung .gaenzlich true true = false ∧
    Entgelt.sperreZulaessig { mahnung with nachfristTage := 14 } .gaenzlich true true = true ∧
    Entgelt.bearbeitungsentgeltVereinbarbar .gaenzlich = true ∧
    Entgelt.sperreZulaessig { mahnung with nachfristTage := 14 } .notruf true true = false := by
  decide

/-- Teil 6: Am neuen Wohnsitz wird nicht angeboten: Kündigung mit zwei Monaten Frist. Wäre es dort
    angeboten, bliebe der Vertrag unverändert (Umzugsentgelt höchstens das Entgelt für den Neuanschluss).
    Die Nummer wird binnen eines Arbeitstags aktiviert, der Dienst höchstens einen Arbeitstag
    unterbrochen; mit Antrag binnen eines Monats nach Vertragsende wird sie übertragen, ohne Antrag nach
    zwei Monaten rückübertragen. -/
theorem umzug_und_nummer :
    Vertrag.umzugFolge lena true false = some .kuendigungZweiMonate ∧
    Vertrag.umzugFolge lena true true = some .weiterErbringen ∧
    Vertrag.umzugsentgeltOk 4900 4900 = true ∧
    Wechsel.aktivierungOk 1 = true ∧ Wechsel.unterbrechungOk 2 = false ∧
    Wechsel.schicksal (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2027, 3, 10⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 20⟩) = .uebertragungDurchzufuehren ∧
    Wechsel.schicksal (AustrianLawLean.Grundlagen.Fristende.argKalender) ⟨2027, 3, 10⟩ ⟨2027, 5, 10⟩ none = .rueckuebertragung := by
  decide +kernel

/-- Teil 7: Für eine große GmbH als Endnutzer greift die Höchstdauer von 24 Monaten nicht; für ein
    Kleinunternehmen schon. -/
theorem unternehmen :
    Vertrag.mindestdauer .sonstiger Vertrag.grossunternehmen 36 = .absGreiftNicht ∧
    Vertrag.mindestdauer .sonstiger Vertrag.kleinunternehmen 36 = .unzulaessig := by
  decide

end AustrianLawLean.Faelle.Handyvertrag
