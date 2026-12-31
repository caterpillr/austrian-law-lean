import AustrianLawLean.VbVG.Verantwortlichkeit
import AustrianLawLean.VbVG.Geldbusse
import AustrianLawLean.VbVG.Ruecktritt
import AustrianLawLean.VbVG.Rechtsnachfolge
import AustrianLawLean.VbVG.Hauptverfahren

/-!
# Fragen: Verbandsverantwortlichkeit

Beispielfragen an die Module zum Verbandsverantwortlichkeitsgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verband

/-! ## Wann haftet die Firma für Straftaten? -/

open VbVG.Verantwortlichkeit in
/-- **Frage:** Ein Angestellter meiner GmbH hat fahrlässig einen Kunden verletzt, die Firma hat dabei
    Aufwand gespart. Die Geschäftsführung hat nie Sicherheitsmaßnahmen angeordnet. Ist die GmbH
    strafrechtlich verantwortlich, auch wenn den Angestellten keine Schuld trifft?
    **Antwort:** Ja, nach § 3 Abs 3 VbVG ist die GmbH für Straftaten von Mitarbeitern verantwortlich,
    wenn die Tat zu ihren Gunsten begangen wurde (§ 3 Abs 1), der Mitarbeiter sie rechtswidrig und
    bei Fahrlässigkeitsdelikten sorgfaltswidrig verwirklicht hat und Entscheidungsträger durch
    Sorgfaltsverstöße die Tat ermöglicht oder erleichtert haben; die Schuld des Mitarbeiters ist nicht
    verlangt. Fehlt der Organisationsmangel, ist die GmbH dagegen nicht verantwortlich.
    Angenommen (Wertungen, seit AP 209c ausdrücklich): Die Tat war rechtswidrig und sorgfaltswidrig; ohne diese Entscheidungen
    wäre die Antwort offen. -/
theorem frage_gmbh_mitarbeiter :
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, rechtswidrig := .ja, schuldhaft := .nein,
               mitarbeiterSorgfaltswidrig := .ja, organisationsmangel := true }
      = .verantwortlichDurchMitarbeiter ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, rechtswidrig := .ja, mitarbeiterSorgfaltswidrig := .ja }
      = .organisationsmangelFehlt := by
  decide

open VbVG.Verantwortlichkeit in
/-- **Frage:** Ich betreibe mein Geschäft als Einzelunternehmer. Gilt für mich das
    Verbandsverantwortlichkeitsgesetz, wenn mein Mitarbeiter eine Straftat begeht? Und wie ist es bei
    einer GmbH oder einer eingetragenen OG?
    **Antwort:** Nein, ein Einzelunternehmer ist kein Verband; Verbände sind nach § 1 Abs 2 VbVG
    juristische Personen, eingetragene Personengesellschaften und Europäische wirtschaftliche
    Interessenvereinigungen. Für eine GmbH oder eine im Firmenbuch eingetragene OG gilt das Gesetz. -/
theorem frage_einzelunternehmer :
    istVerband .einzelunternehmer = false ∧ istVerband .juristischePerson = true ∧
    istVerband .eingetragenePersonengesellschaft = true := by
  decide

/-! ## Was kostet die Verbandsgeldbuße? -/

open VbVG.Geldbusse StGB.AllgemeinerTeil in
/-- **Frage:** Unsere GmbH hat 3,6 Millionen Euro Jahresertrag. Die Tat ist mit bis zu zwei Jahren
    Freiheitsstrafe bedroht. Wie viele Tagessätze und wie viel Geld sind höchstens möglich?
    **Antwort:** Ja, es gibt eine feste Obergrenze: bis zu zwei Jahren Freiheitsstrafe bedeuten höchstens 70
    Tagessätze (§ 4b Abs 1 VbVG, für gewöhnliche Straftaten; bei Verstößen gegen Sanktionen, im Außenhandel oder mit Kriegsmaterial gilt ein anderes Modell). Der Tagessatz liegt bei einem Drittel unter bis einem Drittel über dem 360.
    Teil des Jahresertrags (10 000 Euro), also zwischen 6 666 und 13 333 Euro (§ 4b Abs 2), höchstens
    also etwa 933 000 Euro. -/
theorem frage_hoechstbusse :
    hoechstzahl (.freiheitsstrafeMonate 0 24) = some 70 ∧
    tagessatzSpanne 360000000 false = (666666, 1333333) ∧
    hoechstbusse (.freiheitsstrafeMonate 0 24) 360000000 false = some (70 * 1333333) := by
  decide

open VbVG.Geldbusse StGB.AllgemeinerTeil in
/-- **Frage:** Unsere GmbH soll gegen Sanktionen der Europäischen Union verstoßen haben. Wie hoch kann die Geldbuße sein?
    **Antwort:** Bei Taten seit dem 24. Dezember 2026 richtet sich der Tagessatz nach dem weltweiten Jahresumsatz: höchstens ein Tausendstel davon, im Jahr vor dem ersten Urteil (§ 4a VbVG). Bei bis zu fünf Jahren Strafdrohung sind höchstens 50 Tagessätze möglich, bei 1 Milliarde Euro Umsatz also bis zu 50 Millionen Euro. Für frühere Taten ist offen, ob das neue Recht gilt; lassen Sie das prüfen. -/
theorem frage_sanktionsverstoss_busse :
    modellAm ⟨2026, 12, 24⟩ .sanktG16a false = some .richtlinienumsetzung ∧ modellAm ⟨2026, 12, 23⟩ .kmg7 false = none ∧
    hoechstzahlRichtlinie (.freiheitsstrafeMonate 0 60) = some 50 ∧
    hoechstbusseRichtlinie (.freiheitsstrafeMonate 0 60) (grundlage (some 100000000000) none) = some 5000000000 := by
  decide

open VbVG.Geldbusse in
/-- **Frage:** Unsere Verbandsgeldbuße beträgt 85 Tagessätze. Kann sie ganz bedingt nachgesehen werden?
    **Antwort:** Nein, eine gänzlich bedingte Nachsicht ist nur bis zu 70 Tagessätzen vorgesehen
    (§ 6 Abs 1 VbVG); bei 85 Tagessätzen kommt nur ein Teil in Betracht, mindestens ein Drittel und
    höchstens fünf Sechstel (§ 7), also hier zwischen 29 und 70 Tagessätzen. -/
theorem frage_nachsicht :
    nachsicht 85 ⟨true, true⟩ true = .teilweise ∧
    nachsicht 70 ⟨true, true⟩ false = .ganz ∧
    teilZulaessig 29 85 = true ∧ teilZulaessig 70 85 = true ∧ teilZulaessig 28 85 = false ∧
    teilZulaessig 71 85 = false := by
  decide

/-! ## Gutmachen statt Geldbuße -/

open VbVG.Ruecktritt StGB.AllgemeinerTeil in
/-- **Frage:** Unsere GmbH hat den Schaden aus einer fahrlässigen Körperverletzung (bis zu 6 Monate
    Freiheitsstrafe) voll ersetzt und das sofort nachgewiesen. Kann die Staatsanwaltschaft trotzdem eine
    Verbandsgeldbuße verlangen, wenn wir 40 Tagessätze zahlen wollen?
    **Antwort:** Nein, wenn die übrigen Voraussetzungen vorliegen und eine Geldbuße nicht geboten
    erscheint, hat die Staatsanwaltschaft von der Verfolgung zurückzutreten (§ 19 Abs 1 VbVG); der
    Geldbetrag darf bis zu 50 Tagessätze zuzüglich Kosten betragen. Ohne Schadensgutmachung wäre es
    dagegen nicht so. -/
theorem frage_diversion :
    ergebnis { drohung := .freiheitsstrafeMonate 0 6, schadenGutgemacht := true,
               unverzueglichNachgewiesen := true, massnahme := .geldbetrag 40 } = .ruecktrittGeboten ∧
    ergebnis { drohung := .freiheitsstrafeMonate 0 6, massnahme := .geldbetrag 40 }
      = .wiedergutmachungFehlt := by
  decide

/-! ## Nach dem Urteil -/

open VbVG.Rechtsnachfolge in
/-- **Frage:** Unsere GmbH wurde zu einer Verbandsgeldbuße verurteilt. Kann sie sich das Geld von mir als Mitarbeiterin oder Mitarbeiter
    zurückholen?
    **Antwort:** Nein. Für Strafen und andere Folgen, die die Firma nach diesem Gesetz treffen, ist ein Rückgriff auf Entscheidungsträger und
    Mitarbeiter ausgeschlossen (§ 11 VbVG); nach den Erläuterungen (RV 994 BlgNR 22. GP S 30) etwa auch für Verteidigungskosten, die Kosten
    von Weisungen und Leistungen in der Diversion. Nach dem OGH (1Ob200/23b) geht das auch durch Vertrag nicht; das sagt er dort nur
    nebenbei und nach der Literatur, der Fall betraf eine Rechtsanwaltskanzlei. Gegen die Rechtsberatung kann die Firma die Buße nicht wegen
    der Beratung zur Tat verlangen, wohl aber, wenn nicht auf tätige Reue oder die Kronzeugenregelung hingewiesen wurde. Angenommen: Es geht um
    die Geldbuße oder eine andere Folge nach dem Gesetz. Für andere Schäden sagt § 11 nichts; ob dafür jemand haftet, entscheidet sich nach dem
    allgemeinen Recht. Praktisch: Eine solche Forderung mit Hinweis auf § 11 zurückweisen und sich beraten lassen. -/
theorem frage_rueckgriff :
    vbvgRueckgriff .mitarbeiter .verbandsgeldbusse = .ausgeschlossen ∧ vbvgRueckgriff .entscheidungstraeger .verteidigungskosten = .ausgeschlossen ∧
    vbvgRueckgriff .mitarbeiter .andererSchaden = .nichtNachParagraph11 := by
  decide

open VbVG.Hauptverfahren in
/-- **Frage:** Der Geschäftsführer wurde freigesprochen. Ist die Firma damit aus dem Schneider?
    **Antwort:** Nicht automatisch. Bei einem Freispruch muss die Anklage binnen drei Tagen erklären, ob gegen die Firma ein eigenes Verfahren
    geführt werden soll (§ 22 Abs 3 VbVG). Tut sie das rechtzeitig, kann das Gericht noch über die Firma entscheiden; tut sie es nicht, darf sie
    die Firma dafür nicht mehr verfolgen. Angenommen: Firma und Geschäftsführer standen gemeinsam vor Gericht, niemand sonst wurde wegen
    derselben Tat schuldig gesprochen (sonst läuft das Verfahren gegen die Firma ohne Erklärung weiter), und der Freispruch war am Donnerstag,
    3. Dezember 2026, sodass die Frist am Montag, 7. Dezember endet. Praktisch: Den dritten Tag abwarten und prüfen, ob eine Erklärung
    einlangt. -/
theorem frage_freispruch_firma :
    let tag := AVG.Fristen.tagNr 2026 12 3
    vbvgNachUrteil [.freispruch] = some .erklaerungAnklaeger ∧ vbvgNachUrteil [.freispruch, .schuldspruch] = some .verbandsteil ∧
    vbvgSelbststaendigNachFreispruch Grundlagen.Fristende.kalender2026 tag (tag + 4) true = true ∧
    vbvgSelbststaendigNachFreispruch Grundlagen.Fristende.kalender2026 tag (tag + 5) true = false := by
  decide

open VbVG.Rechtsnachfolge Grundlagen.Wertung in
/-- **Frage:** Unser Betrieb geht auf eine neue GmbH über. Trifft die neue Gesellschaft eine Geldbuße, die gegen die alte verhängt wurde?
    **Antwort:** Das hängt davon ab, wie der Betrieb übergeht. Bei einer Gesamtrechtsnachfolge (etwa Verschmelzung) ja. Bei einer
    Übertragung einzelner Sachen und Rechte nur dann, wenn im Wesentlichen dieselben Eigentümer dahinterstehen und der Betrieb im
    Wesentlichen weitergeführt wird (§ 10 VbVG). Angenommen: Die neue Gesellschaft ist ein Verband im Sinn des Gesetzes. Ob die Voraussetzungen
    vorliegen, entscheidet das Gericht. Praktisch: Vor der Übertragung klären, ob gegen den alten Verband ein Verfahren läuft oder eine
    Geldbuße offen ist. -/
theorem frage_neue_gesellschaft :
    vbvgTrifftNachfolger .gesamt = .ja ∧ vbvgTrifftNachfolger (.einzel .ja .ja) = .ja ∧
    vbvgTrifftNachfolger (.einzel .nein .ja) = .nein := by
  decide

end AustrianLawLean.Fragen.Verband
