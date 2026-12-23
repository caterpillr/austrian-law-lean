import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener

/-!
# Videoüberwachung in der Anstalt (§ 102b StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 102b (`NOR40269737`, seit 1. September 2025). Die Fassung davor wurde nicht gelesen; vor dem 1. September 2025 gibt das Modell keine Antwort.

Zitate:
* **§ 102b StVG:**
  * § 102b Abs 1: „Zur Sicherung der Abschließung der Strafgefangenen von der Außenwelt und zur Sicherung der Ordnung in der Anstalt, insbesondere zur Vorbeugung und Abwehr der Begehung strafbarer Handlungen durch Strafgefangene sowie der Begehung strafbarer Handlungen an Strafgefangenen, und bei einer ernstlichen und erheblichen Gefährdung des Lebens oder der Gesundheit eines Strafgefangenen ist der Anstaltsleiter ermächtigt, technische Mittel zur Bildübertragung in Echtzeit in der Anstalt und an deren Außengrenzen einzusetzen (Echtzeitüberwachung).“
  * § 102b Abs 2 Satz 1: „Das Ermitteln personenbezogener Daten Anwesender mit technischen Mitteln zur Bildaufnahme ist nur aus den im Abs. 1 genannten Gründen und überdies nur im Eingangsbereich, in den Besucher- und Vernehmungszonen, den Gängen im Gesperre, den Örtlichkeiten, die der Beschäftigung und dem Aufenthalt von Strafgefangenen außerhalb der Hafträume dienen, und in vergleichbaren Bereichen sowie an den Außengrenzen der Anstalt zulässig.“
  * § 102b Abs 2 Satz 2: „Die auf diese Weise ermittelten Daten dürfen auch zur Verfolgung einer gerichtlich strafbaren Handlung oder einer Ordnungswidrigkeit verwendet werden.“
  * § 102b Abs 2a Satz 1: „Zum Zweck der Dokumentation von Amtshandlungen, bei denen die Ausübung unmittelbaren Zwanges zu erwarten ist, einschließlich Zwangsbehandlungen, ist der offene Einsatz von Bild- und Tonaufzeichnungsgeräten nach Maßgabe der Bestimmungen dieses Absatzes zulässig.“
  * § 102b Abs 2a Satz 2: „Vor Beginn der Aufzeichnungen ist der Einsatz in verständlicher Weise anzukündigen.“
  * § 102b Abs 2a Satz 3: „Eine Aufzeichnung hat auch auf Verlangen des betroffenen Strafgefangen zu erfolgen.“
  * § 102b Abs 2a Satz 4: „Die auf diese Weise ermittelten personenbezogenen Daten dürfen nur zur Verfolgung von strafbaren Handlungen, die sich während der Amtshandlung ereignet haben, sowie zur Kontrolle der Rechtmäßigkeit der Amtshandlung ausgewertet werden.“
  * § 102b Abs 2a Satz 5: „Bis zu ihrer Auswertung und Löschung sind die Aufzeichnungen gemäß den Bestimmungen des § 54 DSG vor unberechtigter Verarbeitung, insbesondere durch Protokollierung jedes Zugriffs und Verschlüsselung der Daten, zu sichern.“
  * § 102b Abs 2a Satz 6: „Sie sind nach sechs Monaten zu löschen, es sei denn, dass innerhalb dieser Frist wegen der betroffenen Amtshandlung ein Rechtsschutz- oder Strafverfahren eingeleitet wird, in welchem Fall die Aufzeichnungen erst nach rechtskräftigem Abschluss dieses Verfahrens zu löschen sind.“
  * § 102b Abs 2a Satz 7: „Beim Einsatz dieser Bild- und Tonaufzeichnungsgeräte ist besonders darauf zu achten, dass Eingriffe in die Privatsphäre der Betroffenen die Verhältnismäßigkeit zum Anlass wahren.“
  * § 102b Abs 3 Satz 1: „Für andere als in den vorstehenden Absätzen genannte Zwecke, insbesondere zur Leistungskontrolle der Strafvollzugsbediensteten, ist die Videoüberwachung nicht zulässig.“
  * § 102b Abs 3 Satz 2: „In gewöhnlichen Hafträumen, gemeinschaftlichen Sanitärräumen und Räumen, die ausschließlich dem Aufenthalt von Vollzugsbediensteten vorbehalten sind, ist die Videoüberwachung, außer nach Abs. 2a, nicht zulässig.“
  * § 102b Abs 4 Satz 1: „Bei jeglicher Videoüberwachung, insbesondere beim Einsatz von technischen Mitteln zur Bildaufnahme, ist darauf zu achten, dass Eingriffe in die Privatsphäre der Betroffenen die Verhältnismäßigkeit zum Anlass wahren.“
  * § 102b Abs 4 Satz 2: „Im Fall der Überwachung der Außengrenzen der Anstalt ist darauf zu achten, dass der überwachte Bereich im öffentlichen Raum möglichst gering gehalten wird.“
  * § 102b Abs 5 Satz 1: „Der Umstand der Videoüberwachung ist durch geeignete Maßnahmen erkennbar zu machen.“
  * § 102b Abs 5 Satz 2: „Diese Kennzeichnung hat außerhalb der Anstalt örtlich derart zu erfolgen, dass jeder potentiell Betroffene, der ein überwachtes Objekt passieren möchte, tunlichst die Möglichkeit hat, der Videoüberwachung auszuweichen.“
  * § 102b Abs 6: „Aufgezeichnete Daten sind, sofern sie nicht zur weiteren Verfolgung einer gerichtlich strafbaren Handlung oder einer Ordnungswidrigkeit benötigt werden, spätestens nach Ablauf von 72 Stunden, gerechnet vom Zeitpunkt der erstmaligen Aufnahme, zu löschen.“
  * § 102b Abs 7 Satz 1: „Jeder Verwendungsvorgang einer Videoüberwachung ist zu protokollieren.“
  * § 102b Abs 7 Satz 2: „Dies gilt nicht für Fälle der Echtzeitüberwachung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: RIS Justiz unter der Norm § 102b StVG, 0 Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

**Formulierungsfragen ohne erkennbare Folge:**
* § 102b Abs 6 nennt ‚72 Stunden, gerechnet vom Zeitpunkt der erstmaligen Aufnahme‘; § 102b Abs 2a Satz 6 nennt ‚sechs Monaten‘ ohne Beginn. Das Modell rechnet sie ab der Aufzeichnung.
* In § 102b Abs 2a Satz 3 steht ‚Strafgefangen‘ (so im RIS).

## Befunde

* **Nicht überall (`stvgVideoOrte`):** In gewöhnlichen Hafträumen, gemeinschaftlichen Sanitärräumen und Räumen nur für Bedienstete ist die Videoüberwachung außer nach Abs 2a nicht zulässig. Das Aufzeichnen ist auf die im Abs 2 genannten Orte beschränkt, die Echtzeitüberwachung nicht.
* **Zwei Löschfristen (`stvgVideoLoeschfristen`):** Gewöhnliche Aufnahmen sind spätestens nach 72 Stunden ab der ersten Aufnahme zu löschen, die Aufzeichnungen bei Zwangsanwendungen nach sechs Monaten, außer ein Verfahren wird innerhalb dieser Frist eingeleitet.

**Annahmen:** Die 72 Stunden werden als verstrichene Stunden gerechnet (Lesart; eine Zeitumstellung verschiebt die Uhrzeit). Die sechs Monate des Abs 2a laufen ab dem Tag der Aufzeichnung (Lesart, der Wortlaut nennt keinen Beginn), mit Monatsrechnung nach dem gemeinsamen Kalender. ‚ernstliche und erhebliche Gefährdung‘ und die Gründe nach Abs 1 sind Wertungen.

## Nicht modelliert

* @nicht-modelliert p102b/abs2a/satz2: Ankündigung vor Beginn, eine Verfahrenspflicht ohne eigene Rechtsfolge im Modell.
* @nicht-modelliert p102b/abs2a/satz5: Datensicherung nach § 54 DSG; Verweis auf ein anderes Gesetz.
* @nicht-modelliert p102b/abs2a/satz7: Verhältnismäßigkeit, ohne eigenes Merkmal.
* @nicht-modelliert p102b/abs4/satz1: Verhältnismäßigkeit, ohne eigenes Merkmal.
* @nicht-modelliert p102b/abs4/satz2: Außengrenzen: öffentlicher Raum möglichst gering; Art der Gestaltung.
* @nicht-modelliert p102b/abs5/satz1: Kennzeichnung der Überwachung; Art der Umsetzung.
* @nicht-modelliert p102b/abs5/satz2: Kennzeichnung außerhalb der Anstalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 102b StVG (Videoüberwachung: Echtzeit, Aufzeichnung, Orte, Löschfristen) | `stvgVideoOrte`, `stvgVideoLoeschfristen`, `stvgVideoueberwachungStichtage`, `stvgVideoueberwachungGrenzfaelle`

namespace AustrianLawLean.StVG.Videoueberwachung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung (fassungAb)

/-- Gelesener Stand: seit 1. September 2025. -/
def standP102b : Datum := ⟨2025, 9, 1⟩

/-- Wo überwacht wird. -/
inductive Ort where
  | eingangsbereich
  | besucherOderVernehmungszone
  | gangImGesperre
  | beschaeftigungOderAufenthaltAusserhalbHaftraum
  /-- Ein den genannten vergleichbarer Bereich. -/
  | vergleichbarerBereich
  | aussengrenze
  | gewoehnlicherHaftraum
  | gemeinschaftlicherSanitaerraum
  | nurBedienstetenVorbehalten
  /-- Ein anderer Ort in der Anstalt. -/
  | sonstigerOrtInDerAnstalt
  deriving DecidableEq, Repr

/-- § 102b Abs 3 Satz 2: Orte, an denen außer nach Abs 2a nicht überwacht werden darf. -/
def gesperrt : Ort → Bool
  | .gewoehnlicherHaftraum | .gemeinschaftlicherSanitaerraum | .nurBedienstetenVorbehalten => true
  | _ => false

/-- § 102b Abs 2 Satz 1: Orte, an denen auch aufgezeichnet werden darf. -/
def aufzeichnungsOrt : Ort → Bool
  | .eingangsbereich | .besucherOderVernehmungszone | .gangImGesperre | .beschaeftigungOderAufenthaltAusserhalbHaftraum
  | .vergleichbarerBereich | .aussengrenze => true
  | _ => false

/-! ## Echtzeit und Aufzeichnung -/

/-- § 102b Abs 1 und Abs 3 Satz 2: Echtzeitüberwachung zur Sicherung der Abschließung oder der Ordnung oder bei ernstlicher und erheblicher Gefährdung des Lebens oder der Gesundheit; nicht in den gesperrten Räumen. Die Entscheidung liegt beim Anstaltsleiter.
@key p102b/abs1
@key p102b/abs3/satz2 -/
def echtzeitueberwachung (tag : Datum) (anstaltsleiter : Bool) (abschliessungOderOrdnung ernstlicheGefaehrdungLebenGesundheit : Wertung) (ort : Ort) : Option Folge :=
  (fassungAb standP102b standP102b tag).map fun _ =>
    if gesperrt ort then .ausgeschlossen
    else Folge.wenn (Wertung.und (Wertung.ofBool anstaltsleiter) (Wertung.oder abschliessungOderOrdnung ernstlicheGefaehrdungLebenGesundheit))

/-- § 102b Abs 2 Satz 1: Bildaufnahme, die personenbezogene Daten ermittelt, nur aus den Gründen des Abs 1 und nur an den genannten Orten.
@key p102b/abs2/satz1 -/
def aufzeichnungZulaessig (tag : Datum) (grundNachAbs1 : Wertung) (ort : Ort) : Option Folge :=
  (fassungAb standP102b standP102b tag).map fun _ =>
    if aufzeichnungsOrt ort then Folge.nurWenn grundNachAbs1 else .ausgeschlossen

/-- § 102b Abs 2 Satz 2: Die Daten dürfen auch zur Verfolgung einer gerichtlich strafbaren Handlung oder einer Ordnungswidrigkeit verwendet werden. Der Satz erlaubt eine weitere Verwendung; zu anderen Verwendungen sagt er nichts (Grenze: Abs 3 Satz 1).
@key p102b/abs2/satz2 -/
def verwendungZurVerfolgung (straftat ordnungswidrigkeit : Bool) : Folge := if straftat || ordnungswidrigkeit then .besteht else .nichtGeregelt

/-- § 102b Abs 3 Satz 1: Zu anderen Zwecken, insbesondere zur Leistungskontrolle der Bediensteten, ist die Videoüberwachung nicht zulässig.
@key p102b/abs3/satz1 -/
def andererZweckZulaessig (tag : Datum) (zweckNachAbs1bis2a : Bool) : Option Folge :=
  (fassungAb standP102b standP102b tag).map fun _ => Folge.nurWenn (Wertung.ofBool zweckNachAbs1bis2a)

/-! ## Abs 2a: Dokumentation bei Zwangsausübung -/

/-- § 102b Abs 2a Satz 1: Offene Bild- und Tonaufzeichnung nur zur Dokumentation von Amtshandlungen, bei denen unmittelbarer Zwang zu erwarten ist, einschließlich Zwangsbehandlungen.
@key p102b/abs2a/satz1 -/
def dokumentationsaufnahmeZulaessig (tag : Datum) (zwangOderZwangsbehandlungZuErwarten : Wertung) (offen : Bool) : Option Folge :=
  (fassungAb standP102b standP102b tag).map fun _ =>
    Folge.nurWenn (Wertung.und zwangOderZwangsbehandlungZuErwarten (Wertung.ofBool offen))

/-- § 102b Abs 2a Satz 3 mit Satz 1: Ist bei der Amtshandlung unmittelbarer Zwang (auch eine Zwangsbehandlung) zu erwarten und verlangt der betroffene Strafgefangene die Aufzeichnung, hat sie zu erfolgen. Ohne eine solche Amtshandlung gibt es die Pflicht nicht (Lesart: ‚auch‘ knüpft an Satz 1 an).
Ohne Verlangen sagt Satz 3 nichts; ob aufgezeichnet werden darf, richtet sich nach Satz 1 (`dokumentationsaufnahmeZulaessig`).
@key p102b/abs2a/satz3 -/
def aufzeichnungAufVerlangen (tag : Datum) (verlangtVomBetroffenenGefangenen : Bool) (zwangOderZwangsbehandlungZuErwarten : Wertung) : Option Folge :=
  (fassungAb standP102b standP102b tag).map fun _ =>
    if verlangtVomBetroffenenGefangenen then Folge.wenn zwangOderZwangsbehandlungZuErwarten else .nichtGeregelt

/-- § 102b Abs 2a Satz 4: Auswertung nur zur Verfolgung von Straftaten während der Amtshandlung oder zur Kontrolle ihrer Rechtmäßigkeit.
@key p102b/abs2a/satz4 -/
def auswertungZulaessig (straftatWaehrendDerAmtshandlung rechtmaessigkeitskontrolle : Bool) : Folge :=
  Folge.nurWenn (Wertung.ofBool (straftatWaehrendDerAmtshandlung || rechtmaessigkeitskontrolle))

/-- Wann die Aufzeichnung nach Abs 2a zu löschen ist. -/
inductive Loeschung where
  /-- Sechs Monate nach der Aufzeichnung. -/
  | am (tag : Datum)
  /-- Erst nach rechtskräftigem Abschluss des eingeleiteten Verfahrens, am angegebenen Tag des Abschlusses. -/
  | nachAbschluss (abschluss : Datum)
  /-- Das Verfahren läuft noch: kein Löschzeitpunkt. -/
  | verfahrenLaeuft
  deriving DecidableEq, Repr

/-- § 102b Abs 2a Satz 6: Sechs Monate, außer innerhalb dieser Frist wird ein Rechtsschutz- oder Strafverfahren wegen der Amtshandlung eingeleitet; dann nach dessen rechtskräftigem Abschluss.
@key p102b/abs2a/satz6 -/
def loeschungAbs2a (aufzeichnung : Datum) (verfahrenEingeleitetAm : Option Datum) (rechtskraeftigAbgeschlossenAm : Option Datum) : Option Loeschung :=
  (fassungAb standP102b standP102b aufzeichnung).map fun _ =>
    let frist := Datum.plusMonate aufzeichnung 6
    match verfahrenEingeleitetAm with
    | none => .am frist
    | some e =>
      if Datum.lt frist e then .am frist
      else match rechtskraeftigAbgeschlossenAm with
        | some a => .nachAbschluss a
        | none => .verfahrenLaeuft

/-! ## Abs 6, 7: Löschung und Protokoll -/

/-- Spätester Löschzeitpunkt nach Abs 6, in Stunden seit derselben Zeitrechnung wie die Aufnahme. -/
inductive Aufbewahrung where
  | bisStunde (stunde : Nat)
  /-- Die Daten werden zur Verfolgung benötigt: die 72 Stunden gelten nicht. -/
  | benoetigt
  | offen
  deriving DecidableEq, Repr

/-- § 102b Abs 6: Aufgezeichnete Daten sind spätestens 72 Stunden nach der erstmaligen Aufnahme zu löschen, außer sie werden zur Verfolgung benötigt.
@key p102b/abs6 -/
def aufbewahrungAbs6 (erstmaligeAufnahmeStunde : Nat) (zurVerfolgungBenoetigt : Wertung) : Aufbewahrung :=
  match zurVerfolgungBenoetigt with
  | .ja => .benoetigt
  | .nein => .bisStunde (erstmaligeAufnahmeStunde + 72)
  | .offen => .offen

/-- § 102b Abs 7: Jeder Verwendungsvorgang ist zu protokollieren, außer bei Echtzeitüberwachung.
@key p102b/abs7/satz1
@key p102b/abs7/satz2 -/
def protokollPflichtig (echtzeit : Bool) : Folge := Folge.wenn (Wertung.ofBool (!echtzeit))

/-! ## Sätze -/

/-- § 102b Abs 1 bis 3: Im Haftraum nicht, im Gang im Gesperre schon; die Echtzeitüberwachung braucht den Anstaltsleiter und einen Grund. -/
theorem stvgVideoOrte :
    aufzeichnungZulaessig ⟨2026, 12, 23⟩ .ja .gewoehnlicherHaftraum = some .ausgeschlossen
      ∧ aufzeichnungZulaessig ⟨2026, 12, 23⟩ .ja .gangImGesperre = some .nichtAusgeschlossen
      ∧ aufzeichnungZulaessig ⟨2026, 12, 23⟩ .nein .eingangsbereich = some .ausgeschlossen
      ∧ aufzeichnungZulaessig ⟨2026, 12, 23⟩ .ja .sonstigerOrtInDerAnstalt = some .ausgeschlossen
      ∧ echtzeitueberwachung ⟨2026, 12, 23⟩ true .ja .nein .sonstigerOrtInDerAnstalt = some .besteht
      ∧ echtzeitueberwachung ⟨2026, 12, 23⟩ true .nein .ja .gewoehnlicherHaftraum = some .ausgeschlossen
      ∧ echtzeitueberwachung ⟨2026, 12, 23⟩ false .ja .ja .gangImGesperre = some .ausgeschlossen
      ∧ echtzeitueberwachung ⟨2026, 12, 23⟩ true .nein .nein .gangImGesperre = some .ausgeschlossen
      ∧ echtzeitueberwachung ⟨2025, 8, 31⟩ true .ja .ja .gangImGesperre = none
      ∧ andererZweckZulaessig ⟨2026, 12, 23⟩ false = some .ausgeschlossen := by
  decide

/-- § 102b Abs 2a, 6 und 7: Fristen an beiden Rändern, Auswertung und Protokoll. -/
theorem stvgVideoLoeschfristen :
    aufbewahrungAbs6 1000 .nein = .bisStunde 1072 ∧ aufbewahrungAbs6 1000 .ja = .benoetigt ∧ aufbewahrungAbs6 1000 .offen = .offen
      ∧ loeschungAbs2a ⟨2026, 3, 15⟩ none none = some (.am ⟨2026, 9, 15⟩)
      ∧ loeschungAbs2a ⟨2026, 3, 15⟩ (some ⟨2026, 9, 15⟩) none = some .verfahrenLaeuft
      ∧ loeschungAbs2a ⟨2026, 3, 15⟩ (some ⟨2026, 9, 16⟩) none = some (.am ⟨2026, 9, 15⟩)
      ∧ loeschungAbs2a ⟨2026, 3, 15⟩ (some ⟨2026, 4, 1⟩) (some ⟨2027, 2, 1⟩) = some (.nachAbschluss ⟨2027, 2, 1⟩)
      ∧ loeschungAbs2a ⟨2025, 8, 31⟩ none none = none
      ∧ protokollPflichtig true = .ausgeschlossen ∧ protokollPflichtig false = .besteht
      ∧ auswertungZulaessig false false = .ausgeschlossen ∧ verwendungZurVerfolgung false false = .nichtGeregelt
      ∧ dokumentationsaufnahmeZulaessig ⟨2026, 12, 23⟩ .ja false = some .ausgeschlossen
      ∧ aufzeichnungAufVerlangen ⟨2026, 12, 23⟩ true .ja = some .besteht
      ∧ aufzeichnungAufVerlangen ⟨2026, 12, 23⟩ true .nein = some .ausgeschlossen
      ∧ aufzeichnungAufVerlangen ⟨2026, 12, 23⟩ true .offen = some .offen
      ∧ aufzeichnungAufVerlangen ⟨2026, 12, 23⟩ false .ja = some .nichtGeregelt := by
  decide +kernel

/-- Stichtage: Am Tag vor dem ältesten gelesenen Stand gibt keine Funktion eine Antwort, am ersten Tag dieses Standes schon. -/
theorem stvgVideoueberwachungStichtage :
    (echtzeitueberwachung ⟨2025, 8, 31⟩ true .ja .ja .eingangsbereich).isNone = true ∧ (echtzeitueberwachung ⟨2025, 9, 1⟩ true .ja .ja .eingangsbereich).isSome = true
      ∧ (aufzeichnungZulaessig ⟨2025, 8, 31⟩ .ja .eingangsbereich).isNone = true ∧ (aufzeichnungZulaessig ⟨2025, 9, 1⟩ .ja .eingangsbereich).isSome = true
      ∧ (andererZweckZulaessig ⟨2025, 8, 31⟩ true).isNone = true ∧ (andererZweckZulaessig ⟨2025, 9, 1⟩ true).isSome = true
      ∧ (dokumentationsaufnahmeZulaessig ⟨2025, 8, 31⟩ .ja true).isNone = true ∧ (dokumentationsaufnahmeZulaessig ⟨2025, 9, 1⟩ .ja true).isSome = true
      ∧ (aufzeichnungAufVerlangen ⟨2025, 8, 31⟩ true .ja).isNone = true ∧ (aufzeichnungAufVerlangen ⟨2025, 9, 1⟩ true .ja).isSome = true := by
  decide +kernel

/-- Grenzfälle: je ein Anlass genügt. -/
theorem stvgVideoueberwachungGrenzfaelle :
    verwendungZurVerfolgung true false = .besteht
      ∧ verwendungZurVerfolgung false true = .besteht
      ∧ auswertungZulaessig true false = .nichtAusgeschlossen
      ∧ auswertungZulaessig false true = .nichtAusgeschlossen := by
  decide +kernel

end AustrianLawLean.StVG.Videoueberwachung
