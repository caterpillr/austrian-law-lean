import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserrechtsgesetz 1959: Ausnahmen von den Umweltzielen (§§ 30b, 30e, 30f, 30g)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Wasserrechtsgesetz 1959 (WRG, BGBl. Nr. 215/1959, Gesetzesnummer `10010290`): § 30b (`NOR40044093`),
§ 30e (`NOR40151482`), § 30f (`NOR40044097`), § 30g (`NOR40044098`). Die §§ 30b, 30f und 30g gelten in dieser Fassung seit 22. Dezember 2003, § 30e seit 19. Juni 2013;
für frühere Tage liefert das Modell keine Antwort.

Zitate:
* **§ 30b WRG:**
  * § 30b Abs 1 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann mit Verordnung Oberflächenwasserkörper als künstliche oder erheblich veränderte, gegliedert nach Planungsräumen (§ 55b Abs. 2) einstufen, wenn“
  * § 30b Abs 1 Z 1 Satz 1: „die zur Erreichung eines guten ökologischen Zustands erforderlichen Änderungen der hydromorphologischen Merkmale des Oberflächenwasserkörpers signifikante negative Auswirkungen hätten auf“
  * § 30b Abs 1 Z 1 lit a: „die Umwelt im weiteren Sinne oder“
  * § 30b Abs 1 Z 1 lit b: „die Schifffahrt, einschließlich Hafenanlagen oder die Freizeitnutzung oder“
  * § 30b Abs 1 Z 1 lit c: „die Tätigkeiten, zu deren Zweck das Wasser gespeichert wird, wie Trinkwasserversorgung, Stromerzeugung oder Bewässerung oder“
  * § 30b Abs 1 Z 1 lit d: „die Wasserregulierung, Schutz vor Überflutungen, Landentwässerung oder“
  * § 30b Abs 1 Z 1 lit e: „andere ebenso wichtige nachhaltige Entwicklungstätigkeiten des Menschen und“
  * § 30b Abs 1 Z 2 Satz 1: „die nutzbringenden Ziele, denen die veränderten Merkmale des Oberflächenwasserkörpers dienen, nicht in sinnvoller Weise durch andere Mittel erreicht werden können.“
  * § 30b Abs 1 Z 2 Satz 2: „Diese anderen Mittel müssen“
  * § 30b Abs 1 Z 2 lit a: „technisch durchführbar sein und“
  * § 30b Abs 1 Z 2 lit b: „jedenfalls eine wesentlich bessere Umweltoption darstellen und“
  * § 30b Abs 1 Z 2 lit c: „keine unverhältnismäßigen Kosten verursachen.“
  * § 30b Abs 2 Satz 1: „Diese Einstufung und deren Gründe sind im Rahmen der Bestandsaufnahme (§ 55d) im Nationalen Gewässerbewirtschaftungsplan (§ 55c) im einzelnen darzulegen und alle sechs Jahre zu überprüfen.“
  * § 30b Abs 2 Satz 2: „Für die Erstellung des ersten Nationalen Gewässerbewirtschaftungsplans (§ 55c) erfolgt eine endgültige Einstufung gemäß Abs. 1 nach Vorliegen der Überwachungsergebnisse.“
  * § 30b Abs 2 Satz 3: „Eine vorläufige Benennung von potentiell als künstlich oder erheblich verändert einzustufenden Oberflächenwasserkörpern erfolgt im Rahmen und nach dem Verfahren der Ist-Bestandsanalyse (§ 55h Abs. 1).“
  * § 30b Abs 3 Satz 1: „1. Ein künstlicher Oberflächenwasserkörper ist ein von Menschenhand geschaffener Oberflächenwasserkörper.“
  * § 30b Abs 3 Z 2: „Ein erheblich veränderter Oberflächenwasserkörper ist ein Oberflächenwasserkörper, der durch physikalische Veränderungen durch den Menschen in seinem Wesen erheblich verändert wurde und gemäß Abs. 2 entsprechend eingestuft wurde.“
* **§ 30e WRG:**
  * § 30e Abs 1 Satz 1: „Zur stufenweisen Umsetzung der gemäß §§ 30a, c und d festgelegten Umweltziele können die dort vorgesehenen Fristen über den Zeitraum zweier Aktualisierungen ausgehend vom ersten Nationalen Gewässerbewirtschaftungsplan (§ 55c), das ist bis zum 22. Dezember 2021 bzw. bis zum 22. Dezember 2027, im Rahmen der Bestandsaufnahme (§ 55d in Verbindung mit § 55h Abs. 1) verlängert werden, wenn“
  * § 30e Abs 1 Z 1: „der Zustand des beeinträchtigten Oberflächenwasser- oder Grundwasserkörpers nicht weiter verschlechtert wird und“
  * § 30e Abs 1 Z 2 Satz 1: „eine Abschätzung ergibt, dass innerhalb des vorgegebenen Zeitrahmens“
  * § 30e Abs 1 Z 2 lit a: „der Umfang der erforderlichen Verbesserungen aus Gründen der technischen Durchführbarkeit nur in Schritten erreicht werden kann, oder“
  * § 30e Abs 1 Z 2 lit b: „die Verwirklichung der Verbesserungen unverhältnismäßig hohe Kosten verursachen würde, oder“
  * § 30e Abs 1 Z 2 lit c: „die natürlichen Gegebenheiten keine rechtzeitige Verbesserung des Zustands des Oberflächenwasser- oder Grundwasserkörpers zulassen.“
  * § 30e Abs 2: „Hat eine Prüfung gemäß Abs. 1 ergeben, dass eine Zielerreichung bis 22. Dezember 2027 auf Grund von Beeinträchtigungen durch menschliche Tätigkeiten (§§ 59, 59a) oder auf Grund von natürlichen Gegebenheiten nicht möglich ist, kann unter Einhaltung der Voraussetzungen des Abs. 1 für bestimmte Oberflächenwasser- oder Grundwasserkörper die Verwirklichung weniger strenger Umweltziele, als sie gemäß §§ 30a, c und d festgelegt worden sind, vorgesehen werden, wenn die ökologischen und sozioökonomischen Erfordernisse, denen solche menschliche Tätigkeiten dienen, nicht durch andere Mittel erreicht werden können, die eine wesentlich bessere und nicht mit unverhältnismäßig hohen Kosten verbundene Umweltoption darstellen.“
  * § 30e Abs 3 Satz 1: „Die Verlängerung der Frist sowie die Ausnahme vom Umweltziel und die entsprechenden Gründe erfolgen im Nationalen Gewässerbewirtschaftungsplan (§ 55c) und sind im Einzelnen darzulegen und zu erläutern.“
  * § 30e Abs 3 Satz 2: „Diese Festlegungen zur stufenweisen Zielerreichung sind im Verwaltungsverfahren für die Beurteilung der als im öffentlichen Interesse gelegenen anzustrebenden wasserwirtschaftlichen Ordnung heranzuziehen.“
  * § 30e Abs 4 Satz 1: „Darüber hinaus hat der Nationale Gewässerbewirtschaftungsplan zu enthalten:“
  * § 30e Abs 4 Z 1 Satz 1: „in den Fällen des Abs. 1 (Fristverlängerung)“
  * § 30e Abs 4 Z 1 lit a: „eine Zusammenfassung derjenigen Maßnahmen (§ 55c Abs. 2 Z 5), die als erforderlich angesehen werden, um die Oberflächenwasser- oder Grundwasserkörper bis zum Ablauf der verlängerten Frist schrittweise in den geforderten Zustand zu überführen,“
  * § 30e Abs 4 Z 1 lit b: „die Gründe für jede signifikante Verzögerung bei der Umsetzung dieser Maßnahmen und den voraussichtlichen Zeitplan für die Durchführung dieser Maßnahmen (§ 55c Abs. 2 Z 5);“
  * § 30e Abs 4 Z 2 Satz 1: „in den Fällen des Abs. 2 (Ausnahme vom Umweltziel)“
  * § 30e Abs 4 Z 2 lit a: „eine Zusammenfassung derjenigen Maßnahmen (§ 55c Abs. 2 Z 5), die als erforderlich angesehen werden, um im Hinblick auf Oberflächenwasserkörper unter Berücksichtigung der Auswirkungen, die infolge der Art der menschlichen Tätigkeiten oder der Verschmutzung nach vernünftigem Ermessen nicht hätten vermieden werden können, den bestmöglichen ökologischen und chemischen Zustand zu gewährleisten,“
  * § 30e Abs 4 Z 2 lit b: „eine Zusammenfassung derjenigen Maßnahmen (§ 55c Abs. 2 Z 5), die als erforderlich angesehen werden, um im Hinblick auf Grundwasserkörper unter Berücksichtigung der Auswirkungen, die infolge der Art der menschlichen Tätigkeiten oder der Verschmutzung nach vernünftigem Ermessen nicht hätten vermieden werden können, die geringst möglichen Veränderungen des guten Grundwasserzustandes zu gewährleisten.“
  * § 30e Abs 4 Schlussteil: „Die aktualisierten Fassungen des Nationalen Gewässerbewirtschaftungsplans haben eine Überprüfung der Durchführung dieser Maßnahmen und eine Zusammenfassung aller etwaigen zusätzlichen Maßnahmen zu enthalten.“
  * § 30e Abs 5: „Die Vorgehensweise nach Abs. 1 bis 3 darf die Verwirklichung der Umweltziele in anderen Oberflächenwasser- oder Grundwasserkörpern im Planungsraum nicht dauerhaft ausschließen oder gefährden.“
* **§ 30f WRG:**
  * § 30f Abs 1 Satz 1: „Eine vorübergehende Verschlechterung des Zustands von Oberflächenwasser- oder Grundwasserkörpern verstößt nicht gegen die in §§ 30a, c und d festgelegten Ziele, wenn sie“
  * § 30f Abs 1 lit a: „durch aus natürlichen Ursachen herrührende oder durch höhere Gewalt bedingte Umstände, die außergewöhnlich sind oder nach vernünftiger Einschätzung nicht vorhersehbar waren, insbesondere starke Überschwemmungen oder lang anhaltende Dürren bedingt ist oder“
  * § 30f Abs 1 lit b Satz 1: „durch nach vernünftiger Einschätzung nicht vorhersehbare Unfälle entstanden ist und wenn sämtliche nachstehende Bedingungen erfüllt sind:“
  * § 30f Abs 1 lit b Z 1: „Es werden alle praktikablen Vorkehrungen getroffen, um eine weitere Verschlechterung des Zustands zu verhindern und um die Verwirklichung der Umweltziele in von diesen Umständen nicht betroffenen Oberflächenwasser- oder Grundwasserkörpern nicht zu gefährden.“
  * § 30f Abs 1 lit b Z 2: „Im Nationalen Gewässerbewirtschaftungsplan wird festgehalten, unter welchen Bedingungen solche unvorhergesehenen oder außergewöhnlichen Umstände geltend gemacht werden können und welche Indikatoren hierbei zu verwenden sind.“
  * § 30f Abs 1 lit b Z 3: „Die Maßnahmen, die unter solchen außergewöhnlichen Umständen zu ergreifen sind, sind im Maßnahmenprogramm (§ 55c Abs. 2 Z 5) aufgeführt und dürfen, wenn die außergewöhnlichen Umstände vorüber sind, nicht die Wiederherstellung des Zustands des Oberflächenwasser- oder Grundwasserkörpers gefährden.“
  * § 30f Abs 2 Satz 1: „Die Auswirkungen von Umständen, die außergewöhnlich sind oder nach vernünftiger Einschätzung nicht vorhersehbar waren, sind jährlich von den zuständigen Stellen zu überprüfen.“
  * § 30f Abs 2 Satz 2: „Es sind vorbehaltlich einer Abwägung der in § 30e Abs. 1 Z 2 angeführten Gründe alle praktikablen Maßnahmen zu ergreifen, um jenen Zustand, den der Oberflächenwasser- oder Grundwasserkörper hatte, bevor er von solchen Umständen betroffen wurde, sobald wie nach vernünftiger Einschätzung möglich, wiederherzustellen.“
  * § 30f Abs 3: „In die nächste aktualisierte Fassung des Nationalen Gewässerbewirtschaftungsplans ist eine zusammenfassende Darlegung der Auswirkungen der Umstände und der Maßnahmen, die entsprechend Abs. 1 lit. a und b getroffen wurden beziehungsweise noch zu treffen sind, aufzunehmen.“
* **§ 30g WRG:**
  * § 30g Abs 1 Satz 1: „Entsprechend dem kombinierten Ansatz sind“
  * § 30g Abs 1 Z 1: „Emissionen aus Punktquellen, insbesondere aus Abwasserreinigungsanlagen, in Gewässer auf der Grundlage des Standes der Technik (§ 12a) zu begrenzen,“
  * § 30g Abs 1 Z 2: „diffuse Auswirkungen so zu begrenzen, dass sie gegebenenfalls die beste verfügbare Umweltpraxis einschließen.“
  * § 30g Abs 1 Schlussteil: „Das Erfordernis einer Fortschreibung des Standes der Technik oder der besten verfügbaren Umweltpraxis ist jedenfalls dann gegeben, wenn es gemeinschaftsrechtliche Vorschriften oder die Bestandsaufnahme (§ 55d) erfordern.“
  * § 30g Abs 2: „Sofern auf Grund von gemäß §§ 30a, c und d festgelegten Umweltzielen strengere Begrenzungen erforderlich sind, als sie aus einer Anwendung des Abs. 1 zu erfüllen wären, so sind für diese Oberflächenwasser- oder Grundwasserkörper im Maßnahmenprogramm beziehungsweise in Umsetzung der Maßnahmenprogramme dementsprechend strengere Emissionsbegrenzungen festzulegen.“
  * § 30g Abs 3 Satz 1: „Sofern auf Grund von gemäß §§ 30a, c und d festgelegten Umweltzielen weniger strenge Begrenzungen zulässig sind, als sie aus einer Anwendung des Abs. 1 zu erfüllen wären, dürfen – soweit nicht gemeinschaftsrechtliche Regelungen entgegenstehen – weniger strenge Begrenzungen festgelegt werden.“
  * § 30g Abs 3 Satz 2: „Für Abwassereinleitungen (Abs. 1 Z 1) gilt dies nur unter den Voraussetzungen der §§ 33b Abs. 10 bzw. 33c Abs. 8.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Zum Vergleich gelesen: Richtlinie 2000/60/EG Art 4 Abs 6 (CELEX 32000L0060, mit `tools/cellar.py` geladen):
‚Eine vorübergehende Verschlechterung des Zustands von Wasserkörpern verstößt nicht gegen die Anforderungen dieser Richtlinie, wenn sie […] durch nach vernünftiger Einschätzung nicht
vorhersehbare Unfälle entstanden sind, und wenn sämtliche nachstehenden Bedingungen erfuellt sind:‘ Dort folgen die Bedingungen a bis e als eigene Liste nach dem ganzen Satz.

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz `WRG §30b`, `§30e`, `§30f`, `§30g` (je 0); VwGH `WRG 1959 §30f` (0), `WRG 1959 §30g` (2 Treffer, beide gelesen). VfGH nicht abgefragt.

* **§ 30g, VwGH 2009/07/0037** (17. 6. 2010, `ECLI:AT:VWGH:2010:2009070037.X06`): »Aus dem Entfall des § 12a Abs. 2 WRG 1959 idF der WRG-Novelle 1997 durch die WRG-Novelle 2003 kann nicht geschlossen werden, dass die Verpflichtung zur Einhaltung des Standes der Technik allgemein nur mehr im Bereich von Emissionen (§ 30g WRG 1959)« Der Stand der Technik gilt nicht nur für Emissionen; § 30g ist nicht die einzige Grundlage. Nicht gerechnet.
* **§ 30a Abs 1 und § 30e, VwGH Ro 2020/07/0004** (6. 5. 2024, `ECLI:AT:VWGH:2024:RO2020070004.J05`): »Das ist - vorbehaltlich abweichender Festlegungen (§ 30e WRG 1959) - zumindest ein guter ökologischer und ein guter chemischer Zustand (§ 30a Abs. 1 WRG 1959).« Festlegungen nach § 30e ändern den Maßstab.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 30f Abs 1: gelten die Bedingungen Z 1 bis 3 auch bei Naturereignissen?** Im RIS stehen die Z 1 bis 3 unter lit b (Unfälle). Die Richtlinie, die § 30f umsetzt (Art 4 Abs 6), stellt dieselben Bedingungen (dort a bis e) hinter beide Fälle. Das Modell rechnet beide Lesarten: Bei einem Naturereignis ohne erfüllte Bedingungen ist das Ergebnis offen.
* **§ 30e Abs 2: gilt die Alternativenprüfung auch bei natürlichen Gegebenheiten?** Die Voraussetzung nennt die Erfordernisse, „denen solche menschliche Tätigkeiten dienen“. Beruht die Unmöglichkeit allein auf natürlichen Gegebenheiten, gibt es solche Tätigkeiten nicht. Das Modell rechnet dann beide Lesarten und gibt offen aus, wenn sie auseinandergehen.

## Annahmen

* § 30e Abs 2 verlangt „unter Einhaltung der Voraussetzungen des Abs. 1“: Zustand nicht weiter verschlechtert, ein Grund nach Z 2, und nach Abs 5 keine dauerhafte Gefährdung anderer Wasserkörper.
* Ob eine Verlängerung im Plan steht (§ 30e Abs 3), prüft `zielfrist` nicht: Die Eingabe ist die Stufe, die im Plan festgelegt ist.

## Befunde

* **Alle Bedingungen (`wrg_verlaengerung_braucht_alle`):** Eine Fristverlängerung braucht, dass der Zustand sich nicht weiter verschlechtert, einen der drei Gründe (nur einer genügt) und dass andere Wasserkörper nicht dauerhaft gefährdet werden.
* **Unfall braucht alle drei Bedingungen (`wrg_unfall_braucht_alle_bedingungen`):** Fehlt bei einem Unfall eine der drei, ist die Verschlechterung nicht gedeckt.

## Nicht modelliert

* @nicht-modelliert p30b/abs3/satz1: Begriffsbestimmung des künstlichen Wasserkörpers (von Menschenhand geschaffen), ohne eigene Regel
* @nicht-modelliert p30b/abs2/satz1: Pflicht zur Darlegung und Überprüfung im Plan
* @nicht-modelliert p30b/abs2/satz2: Zeitpunkt der ersten Einstufung, abgeschlossen
* @nicht-modelliert p30b/abs2/satz3: Verfahren der vorläufigen Benennung
* @nicht-modelliert p30e/abs3/satz1: Form der Festlegung im Plan, kein weiteres Merkmal der Zulässigkeit
* @nicht-modelliert p30e/abs3/satz2: Heranziehung der Festlegungen im Verwaltungsverfahren
* @nicht-modelliert p30e/abs4/satz1: Inhalt des Plans
* @nicht-modelliert p30e/abs4/z1/satz1: Inhalt des Plans
* @nicht-modelliert p30e/abs4/z1/lita: Inhalt des Plans
* @nicht-modelliert p30e/abs4/z1/litb: Inhalt des Plans
* @nicht-modelliert p30e/abs4/z2/satz1: Inhalt des Plans
* @nicht-modelliert p30e/abs4/z2/lita: Inhalt des Plans
* @nicht-modelliert p30e/abs4/z2/litb: Inhalt des Plans
* @nicht-modelliert p30e/abs4/s1: Inhalt der Aktualisierungen
* @nicht-modelliert p30f/abs2/satz1: Überprüfungspflicht der Stellen
* @nicht-modelliert p30f/abs2/satz2: Pflicht zur Wiederherstellung nach Abwägung, fachlich
* @nicht-modelliert p30f/abs3: Inhalt des Plans
* @nicht-modelliert p30g/abs1/satz1: Einleitung zum kombinierten Ansatz
* @nicht-modelliert p30g/abs1/s1: Anlass zur Fortschreibung des Standes der Technik, fachlich

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30b, 30e, 30f, 30g WRG: Einstufung als erheblich veränderte Gewässer, Fristen 2015, 2021 und 2027, weniger strenge Ziele, vorübergehende Verschlechterung | `wrg_verlaengerung_braucht_alle`, `wrg_unfall_braucht_alle_bedingungen`, `wrg_naturereignis_ohne_bedingungen_offen`

namespace AustrianLawLean.WRG.Zielausnahmen30b

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag gelten die gelesenen Fassungen der §§ 30b, 30f und 30g. -/
def stand2003 : Datum := ⟨2003, 12, 22⟩
/-- Ab diesem Tag gilt die gelesene Fassung des § 30e. -/
def stand30e : Datum := ⟨2013, 6, 19⟩

/-- Ergebnis einer Ermessensentscheidung: die Behörde oder der Minister darf, darf nicht, oder offen. -/
inductive Zulaessig where
  /-- Zulässig; ob davon Gebrauch gemacht wird, ist Ermessen. -/
  | zulaessig
  | ausgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- Die Wertung als Zulässigkeit. -/
def ofWertung : Wertung → Zulaessig
  | .ja => .zulaessig
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- § 30b Abs 1 Z 1 WRG: die Änderungen für einen guten ökologischen Zustand hätten signifikante negative Auswirkungen auf eines der fünf Güter (eines genügt).
    @key p30b/abs1/z1/satz1
    @key p30b/abs1/z1/lita
    @key p30b/abs1/z1/litb
    @key p30b/abs1/z1/litc
    @key p30b/abs1/z1/litd
    @key p30b/abs1/z1/lite -/
def negativeAuswirkungen (umwelt schifffahrtOderFreizeit speicherzwecke regulierungOderHochwasserschutz andereEntwicklung : Wertung) : Wertung :=
  umwelt.oder (schifffahrtOderFreizeit.oder (speicherzwecke.oder (regulierungOderHochwasserschutz.oder andereEntwicklung)))

/-- § 30b Abs 1 Z 2 Satz 2 WRG: taugliche andere Mittel sind technisch durchführbar und eine wesentlich bessere Umweltoption und ohne unverhältnismäßige Kosten (alle drei).
    @key p30b/abs1/z2/satz2
    @key p30b/abs1/z2/lita
    @key p30b/abs1/z2/litb
    @key p30b/abs1/z2/litc -/
def tauglichesAnderesMittel (durchfuehrbar wesentlichBesser verhaeltnismaessig : Wertung) : Wertung :=
  durchfuehrbar.und (wesentlichBesser.und verhaeltnismaessig)

/-- § 30b Abs 1 WRG: Darf der Minister als künstlich oder erheblich verändert einstufen? Z 1 und Z 2 müssen erfüllt sein; Z 2: es gibt kein taugliches anderes Mittel.
    @key p30b/abs1/satz1
    @key p30b/abs1/z2/satz1 -/
def einstufungZulaessig (tag : Datum) (auswirkungen tauglichesMittel : Wertung) : Option Zulaessig :=
  if Datum.lt tag stand2003 then none else some (ofWertung (auswirkungen.und tauglichesMittel.nicht))

/-- § 30b Abs 3 Z 2 WRG: erheblich verändert ist, wer durch physikalische Veränderungen durch den Menschen in seinem Wesen erheblich verändert **und** so eingestuft wurde.
    @key p30b/abs3/z2 -/
def istErheblichVeraendert (physischWesentlichVeraendert : Wertung) (eingestuft : Bool) : Wertung :=
  physischWesentlichVeraendert.und (Wertung.ofBool eingestuft)

/-- Der späteste Tag, bis zu dem § 30e Abs 1 eine Verlängerung kennt: „bis zum 22. Dezember 2027“. -/
def hoechstfrist30e : Datum := ⟨2027, 12, 22⟩

/-- § 30e Abs 1 und 5 WRG: Darf die Frist verlängert werden? Nach dem 22. Dezember 2027 gibt es nach Abs 1 keine Verlängerung mehr, auch nicht wegen natürlicher Gegebenheiten. Zustand nicht weiter verschlechtert (Z 1), ein Grund nach Z 2 (lit a, b oder c) und keine dauerhafte Gefährdung anderer
    Wasserkörper (Abs 5).
    @key p30e/abs1/satz1
    @key p30e/abs1/z1
    @key p30e/abs1/z2/satz1
    @key p30e/abs1/z2/lita
    @key p30e/abs1/z2/litb
    @key p30e/abs1/z2/litc
    @key p30e/abs5 -/
def verlaengerungZulaessig (tag : Datum) (nichtWeiterVerschlechtert nurInSchritten unverhaeltnismaessigTeuer naturgegeben andereDauerhaftGefaehrdet : Wertung) : Option Zulaessig :=
  if Datum.lt tag stand30e then none
  else if Datum.lt hoechstfrist30e tag then some .ausgeschlossen
  else some (ofWertung (nichtWeiterVerschlechtert.und ((nurInSchritten.oder (unverhaeltnismaessigTeuer.oder naturgegeben)).und andereDauerhaftGefaehrdet.nicht)))

/-- Die im Plan festgelegte Verlängerung nach § 30e Abs 1. -/
inductive Verlaengerung where
  | keine
  /-- Eine Aktualisierung: bis 22. Dezember 2021. -/
  | erste
  /-- Zwei Aktualisierungen: bis 22. Dezember 2027. -/
  | zweite
  deriving DecidableEq, Repr

/-- §§ 30a, 30c, 30d und 30e Abs 1 WRG: bis wann ist das Ziel zu erreichen? 22. Dezember 2015, verlängert 2021 oder 2027. -/
def zielfrist : Verlaengerung → Datum
  | .keine => ⟨2015, 12, 22⟩
  | .erste => ⟨2021, 12, 22⟩
  | .zweite => ⟨2027, 12, 22⟩

/-- Worauf die Unmöglichkeit der Zielerreichung bis 2027 beruht (§ 30e Abs 2). -/
inductive Ursache where
  | menschlicheTaetigkeit
  | natuerlich
  /-- Weder das eine noch das andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 30e Abs 2 WRG: Dürfen weniger strenge Umweltziele vorgesehen werden? Es braucht die Voraussetzungen des Abs 1 (`voraussetzungenAbs1`), die Unmöglichkeit der Zielerreichung bis 2027 aus
    menschlicher Tätigkeit oder natürlichen Gegebenheiten und dass die Erfordernisse der Tätigkeit nicht durch ein wesentlich besseres, nicht unverhältnismäßig teures Mittel erreicht werden
    können (`besseresMittelVorhanden`). Bei nur natürlichen Gegebenheiten ist offen, ob diese Alternativenprüfung gilt.
    @key p30e/abs2 -/
def wenigerStrengeZiele (tag : Datum) (voraussetzungenAbs1 : Zulaessig) (bis2027Unmoeglich : Wertung) (ursache : Ursache) (besseresMittelVorhanden : Wertung) : Option Zulaessig :=
  if Datum.lt tag stand30e then none
  else
    let grund : Wertung := match voraussetzungenAbs1 with
      | .zulaessig => .ja
      | .ausgeschlossen => .nein
      | .offen => .offen
    let basis := grund.und bis2027Unmoeglich
    some (match ursache with
      | .sonstige => .ausgeschlossen
      | .menschlicheTaetigkeit => ofWertung (basis.und besseresMittelVorhanden.nicht)
      | .natuerlich =>
          let ohnePruefung := ofWertung basis
          let mitPruefung := ofWertung (basis.und besseresMittelVorhanden.nicht)
          if ohnePruefung = mitPruefung then ohnePruefung else .offen)

/-- Die Ursache einer vorübergehenden Verschlechterung (§ 30f Abs 1). -/
inductive Ereignis where
  /-- Natürliche Ursache oder höhere Gewalt; `aussergewoehnlichOderUnvorhersehbar` (eines genügt). -/
  | naturOderHoehereGewalt (aussergewoehnlich unvorhersehbar : Wertung)
  /-- Unfall; `unvorhersehbar` nach vernünftiger Einschätzung. -/
  | unfall (unvorhersehbar : Wertung)
  /-- Eine andere Ursache. -/
  | sonstiges

/-- § 30f Abs 1 lit b Z 1 bis 3 WRG: alle Vorkehrungen getroffen, Bedingungen und Indikatoren im Plan, Maßnahmen im Maßnahmenprogramm, die die Wiederherstellung nicht gefährden.
    @key p30f/abs1/litb/z1
    @key p30f/abs1/litb/z2
    @key p30f/abs1/litb/z3 -/
def bedingungen (vorkehrungenGetroffen imPlanFestgehalten massnahmenImProgramm : Wertung) : Wertung :=
  vorkehrungenGetroffen.und (imPlanFestgehalten.und massnahmenImProgramm)

/-- Ergebnis nach § 30f Abs 1: nur, ob diese Bestimmung die Verschlechterung deckt. §§ 30a und 30c gelten „unbeschadet § 104a“, der auf anderem Weg Verschlechterungen zulassen kann. -/
inductive Deckung30f where
  /-- Kein Verstoß gegen die Ziele nach § 30f. -/
  | gedeckt
  | nachParagraf30fNichtGedeckt
  | offen
  deriving DecidableEq, Repr

/-- Die Wertung als Deckung nach § 30f. -/
def deckungAus : Wertung → Deckung30f
  | .ja => .gedeckt
  | .nein => .nachParagraf30fNichtGedeckt
  | .offen => .offen

/-- § 30f Abs 1 WRG: Verstößt die Verschlechterung nicht gegen die Ziele? Sie muss vorübergehend sein. Bei einem Unfall braucht es alle Bedingungen; bei einem Naturereignis werden beide
    Lesarten gerechnet (Bedingungen nur für Unfälle, oder wie in der Richtlinie für beide) und nur bei Übereinstimmung entschieden.
    @key p30f/abs1/satz1
    @key p30f/abs1/lita
    @key p30f/abs1/litb/satz1 -/
def verschlechterungGedeckt (tag : Datum) (voruebergehend : Wertung) (e : Ereignis) (b : Wertung) : Option Deckung30f :=
  if Datum.lt tag stand2003 then none
  else some (match e with
    | .sonstiges => .nachParagraf30fNichtGedeckt
    | .unfall u => deckungAus (voruebergehend.und (u.und b))
    | .naturOderHoehereGewalt a u =>
        let nurUnfall := deckungAus (voruebergehend.und (a.oder u))
        let auchNatur := deckungAus (voruebergehend.und ((a.oder u).und b))
        if nurUnfall = auchNatur then nurUnfall else .offen)

/-- Welche Emissionsbegrenzung nach § 30g festzulegen ist. -/
inductive Begrenzung where
  /-- Stand der Technik (Punktquellen) oder beste verfügbare Umweltpraxis (diffuse Quellen), Abs 1. -/
  | nachAbs1
  /-- Strengere Begrenzungen sind festzulegen (Abs 2). -/
  | strenger
  /-- Weniger strenge dürfen festgelegt werden (Abs 3). -/
  | wenigerStrengZulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 30g WRG: Erfordern die Umweltziele Strengeres, ist es festzulegen. Sind weniger strenge Begrenzungen zulässig, dürfen sie festgelegt werden, soweit Gemeinschaftsrecht nicht
    entgegensteht und bei Abwassereinleitungen nur unter den Voraussetzungen der §§ 33b Abs 10 oder 33c Abs 8. Fehlt eine Voraussetzung dafür, bleibt es bei Abs 1.
    @key p30g/abs1/z1
    @key p30g/abs1/z2
    @key p30g/abs2
    @key p30g/abs3/satz1
    @key p30g/abs3/satz2 -/
def begrenzung (tag : Datum) (strengerErforderlich wenigerZulaessig gemeinschaftsrechtEntgegen : Wertung) (abwassereinleitung : Bool) (voraussetzungen33 : Wertung) : Option Begrenzung :=
  if Datum.lt tag stand2003 then none
  else some (match strengerErforderlich with
    | .ja => .strenger
    | .offen => .offen
    | .nein =>
        match wenigerZulaessig.und (gemeinschaftsrechtEntgegen.nicht.und (if abwassereinleitung then voraussetzungen33 else .ja)) with
        | .ja => .wenigerStrengZulaessig
        | .nein => .nachAbs1
        | .offen => .offen)

/-- § 30e Abs 1 und 5: alle Bedingungen; einer der drei Gründe genügt. -/
theorem wrg_verlaengerung_braucht_alle :
    verlaengerungZulaessig stand30e .ja .ja .nein .nein .nein = some .zulaessig ∧ verlaengerungZulaessig stand30e .ja .nein .ja .nein .nein = some .zulaessig ∧
    verlaengerungZulaessig stand30e .ja .nein .nein .ja .nein = some .zulaessig ∧ verlaengerungZulaessig stand30e .ja .nein .nein .nein .nein = some .ausgeschlossen ∧
    verlaengerungZulaessig stand30e .nein .ja .ja .ja .nein = some .ausgeschlossen ∧ verlaengerungZulaessig stand30e .ja .ja .ja .ja .ja = some .ausgeschlossen ∧
    verlaengerungZulaessig ⟨2013, 6, 18⟩ .ja .ja .ja .ja .nein = none ∧
    verlaengerungZulaessig ⟨2027, 12, 22⟩ .ja .ja .nein .nein .nein = some .zulaessig ∧ verlaengerungZulaessig ⟨2027, 12, 23⟩ .ja .ja .nein .nein .nein = some .ausgeschlossen ∧
    verlaengerungZulaessig ⟨2030, 1, 1⟩ .ja .nein .nein .ja .nein = some .ausgeschlossen := by decide

/-- § 30e Abs 2: ohne die Voraussetzungen des Abs 1, ohne Unmöglichkeit bis 2027 oder aus anderer Ursache ausgeschlossen; bei menschlicher Tätigkeit entscheidet die Alternativenprüfung, bei nur
    natürlichen Gegebenheiten bleibt der Fall mit besserem Mittel offen. -/
theorem wrg_wenigerStreng_ursachen :
    wenigerStrengeZiele stand30e .zulaessig .ja .menschlicheTaetigkeit .nein = some .zulaessig ∧
    wenigerStrengeZiele stand30e .zulaessig .ja .menschlicheTaetigkeit .ja = some .ausgeschlossen ∧
    wenigerStrengeZiele stand30e .zulaessig .ja .natuerlich .nein = some .zulaessig ∧
    wenigerStrengeZiele stand30e .zulaessig .ja .natuerlich .ja = some .offen ∧
    wenigerStrengeZiele stand30e .ausgeschlossen .ja .natuerlich .nein = some .ausgeschlossen ∧
    wenigerStrengeZiele stand30e .offen .ja .menschlicheTaetigkeit .nein = some .offen ∧
    wenigerStrengeZiele stand30e .zulaessig .nein .natuerlich .nein = some .ausgeschlossen ∧
    wenigerStrengeZiele stand30e .zulaessig .ja .sonstige .nein = some .ausgeschlossen ∧
    wenigerStrengeZiele ⟨2013, 6, 18⟩ .zulaessig .ja .menschlicheTaetigkeit .nein = none := by decide

/-- § 30f Abs 1 lit b: Unfall nur mit allen Bedingungen, unvorhersehbar und vorübergehend. -/
theorem wrg_unfall_braucht_alle_bedingungen :
    verschlechterungGedeckt stand2003 .ja (.unfall .ja) (bedingungen .ja .ja .ja) = some .gedeckt ∧
    verschlechterungGedeckt stand2003 .ja (.unfall .ja) (bedingungen .ja .nein .ja) = some .nachParagraf30fNichtGedeckt ∧
    verschlechterungGedeckt stand2003 .ja (.unfall .ja) (bedingungen .nein .ja .ja) = some .nachParagraf30fNichtGedeckt ∧
    verschlechterungGedeckt stand2003 .ja (.unfall .ja) (bedingungen .ja .ja .nein) = some .nachParagraf30fNichtGedeckt ∧
    verschlechterungGedeckt stand2003 .ja (.unfall .nein) (bedingungen .ja .ja .ja) = some .nachParagraf30fNichtGedeckt ∧
    verschlechterungGedeckt stand2003 .nein (.unfall .ja) (bedingungen .ja .ja .ja) = some .nachParagraf30fNichtGedeckt ∧
    verschlechterungGedeckt stand2003 .ja .sonstiges (bedingungen .ja .ja .ja) = some .nachParagraf30fNichtGedeckt ∧
    verschlechterungGedeckt ⟨2003, 12, 21⟩ .ja (.unfall .ja) .ja = none := by decide

/-- § 30f Abs 1 lit a: bei einem Naturereignis entscheiden die Bedingungen nur, wenn beide Lesarten dasselbe sagen: erfüllt zulässig, nicht erfüllt offen; ohne Außergewöhnlichkeit oder
    Unvorhersehbarkeit nicht gedeckt (eines der beiden Merkmale genügt). -/
theorem wrg_naturereignis_ohne_bedingungen_offen :
    verschlechterungGedeckt stand2003 .ja (.naturOderHoehereGewalt .ja .nein) (bedingungen .ja .ja .ja) = some .gedeckt ∧
    verschlechterungGedeckt stand2003 .ja (.naturOderHoehereGewalt .nein .ja) (bedingungen .ja .ja .ja) = some .gedeckt ∧
    verschlechterungGedeckt stand2003 .ja (.naturOderHoehereGewalt .ja .nein) (bedingungen .nein .nein .nein) = some .offen ∧
    verschlechterungGedeckt stand2003 .ja (.naturOderHoehereGewalt .nein .nein) (bedingungen .ja .ja .ja) = some .nachParagraf30fNichtGedeckt := by decide

/-- § 30b: Einstufen nur mit negativen Auswirkungen und ohne taugliches anderes Mittel. -/
theorem wrg_einstufung_beide_voraussetzungen :
    einstufungZulaessig stand2003 .ja .nein = some .zulaessig ∧ einstufungZulaessig stand2003 .ja .ja = some .ausgeschlossen ∧
    einstufungZulaessig stand2003 .nein .nein = some .ausgeschlossen ∧ einstufungZulaessig stand2003 .ja .offen = some .offen ∧
    einstufungZulaessig ⟨2003, 12, 21⟩ .ja .nein = none ∧
    negativeAuswirkungen .nein .nein .ja .nein .nein = .ja ∧ negativeAuswirkungen .nein .nein .nein .nein .nein = .nein ∧
    negativeAuswirkungen .ja .nein .nein .nein .nein = .ja ∧ negativeAuswirkungen .nein .ja .nein .nein .nein = .ja ∧
    negativeAuswirkungen .nein .nein .nein .ja .nein = .ja ∧ negativeAuswirkungen .nein .nein .nein .nein .ja = .ja := by decide

/-- § 30b Abs 1 Z 2: das andere Mittel muss alle drei Eigenschaften haben; § 30b Abs 3: erheblich verändert nur mit Einstufung. -/
theorem wrg_anderes_mittel_und_einstufung :
    tauglichesAnderesMittel .ja .ja .ja = .ja ∧ tauglichesAnderesMittel .nein .ja .ja = .nein ∧ tauglichesAnderesMittel .ja .nein .ja = .nein ∧
    tauglichesAnderesMittel .ja .ja .nein = .nein ∧ istErheblichVeraendert .ja false = .nein ∧ istErheblichVeraendert .ja true = .ja ∧ istErheblichVeraendert .nein true = .nein := by decide

/-- § 30g: Strengeres geht vor; weniger Strenges nur ohne entgegenstehendes Gemeinschaftsrecht und bei Abwasser nur mit den Voraussetzungen der §§ 33b, 33c. -/
theorem wrg_begrenzung_faelle :
    begrenzung stand2003 .ja .ja .nein false .ja = some .strenger ∧ begrenzung stand2003 .nein .ja .nein false .nein = some .wenigerStrengZulaessig ∧
    begrenzung stand2003 .nein .ja .nein true .nein = some .nachAbs1 ∧ begrenzung stand2003 .nein .ja .nein true .ja = some .wenigerStrengZulaessig ∧
    begrenzung stand2003 .nein .ja .ja false .ja = some .nachAbs1 ∧ begrenzung stand2003 .nein .nein .nein false .ja = some .nachAbs1 ∧
    begrenzung stand2003 .offen .ja .nein false .ja = some .offen ∧ begrenzung stand2003 .nein .offen .nein false .ja = some .offen ∧
    begrenzung ⟨2003, 12, 21⟩ .ja .ja .nein false .ja = none := by decide

/-- Die Fristen des § 30e Abs 1 und der §§ 30a, 30c, 30d. -/
theorem wrg_zielfristen : zielfrist .keine = ⟨2015, 12, 22⟩ ∧ zielfrist .erste = ⟨2021, 12, 22⟩ ∧ zielfrist .zweite = ⟨2027, 12, 22⟩ := by decide

/-- Die Fassungstage der §§ 30b und 30e: am Tag selbst eine Antwort, am Vortag keine. -/
theorem wrg_ausnahmen_fassungstage :
    einstufungZulaessig ⟨2003, 12, 22⟩ .ja .nein ≠ none ∧ einstufungZulaessig ⟨2003, 12, 21⟩ .ja .nein = none ∧
    verlaengerungZulaessig ⟨2013, 6, 19⟩ .ja .ja .nein .nein .nein ≠ none ∧ verlaengerungZulaessig ⟨2013, 6, 18⟩ .ja .ja .nein .nein .nein = none := by decide

end AustrianLawLean.WRG.Zielausnahmen30b
