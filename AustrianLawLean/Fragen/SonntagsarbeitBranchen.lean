import AustrianLawLean.ARGV.Grundregel

/-!
# Fragen: Sonntagsarbeit je Branche

Beispielfragen zu den Modulen über die Arbeitsruhegesetz-Verordnung (`ARGV`). Die Antworten gelten im Modell: Sie sagen,
was die Verordnung erlaubt. Gesetz, Kollektivvertrag und Bewilligungen können anderes vorsehen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SonntagsarbeitBranchen

open AustrianLawLean.ARGV
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie arbeiten in einem Blumengeschäft, das der Bundesinnung der Gärtner und Blumenbinder angehört. Darf man Sie am
    Muttertag bis 17 Uhr im Verkauf beschäftigen?
    **Antwort:** Ja, wenn der Muttertag einer der höchstens sechs Sonn- oder Feiertage des Jahres ist, an denen der Betrieb das
    nützt. Am Samstag davor geht es ebenfalls bis 17 Uhr. Ob die Uhrzeit auch am Sonntag gilt, lässt der Text offen. Für ein
    Geschäft außerhalb der Innung sagt die Verordnung hier nicht Ja. -/
theorem frage_blumen_muttertag :
    zulaessig blumenFesttage .ja (fun _ => .ja) none ⟨2027, 5, 9⟩ (10 * 60) (some 6) = some .ja ∧
    zulaessig blumenFesttage .ja (fun _ => .ja) none ⟨2027, 5, 9⟩ (10 * 60) (some 7) = some .nein ∧
    zulaessig blumenFesttage .ja (fun _ => .ja) none ⟨2027, 5, 8⟩ (16 * 60) none = some .ja ∧
    zulaessig blumenFesttage .ja (fun _ => .ja) none ⟨2027, 5, 9⟩ (18 * 60) (some 6) = some .offen ∧
    zulaessig blumenFesttage .ja (fun _ => .nein) none ⟨2027, 5, 9⟩ (10 * 60) (some 6) = some .nein := by decide

/-- **Frage:** Dürfen Angestellte am Sonntag Christbäume verkaufen?
    **Antwort:** Nicht unbedingt. Die Verordnung erlaubt es an Sonntagen vom 12. bis 24. Dezember von 8 bis 20 Uhr. An anderen
    Sonntagen erlaubt diese Zeile nichts. -/
theorem frage_christbaum_sonntag :
    zulaessig christbaum .ja (fun _ => .ja) none ⟨2027, 12, 19⟩ (8 * 60) none = some .ja ∧
    zulaessig christbaum .ja (fun _ => .ja) none ⟨2027, 12, 19⟩ (20 * 60) none = some .nein ∧
    zulaessig christbaum .ja (fun _ => .ja) none ⟨2027, 12, 5⟩ (10 * 60) none = some .nein := by decide

/-- **Frage:** Ihre Friseurin soll am Sonntag in einem Hotel arbeiten. Erlaubt das die Verordnung?
    **Antwort:** Nicht unbedingt. Für Friseure nennt sie Badeanstalten, internationale Flugplätze und bestimmte Bahnhöfe, sonntags
    Hallenbäder und diese Orte von 8 bis 13 Uhr. In Hotels nennt sie Fußpflege, Kosmetik und Massage, nicht das Frisieren. Ein
    Verbot folgt daraus allein nicht, weil Gesetz oder Kollektivvertrag mehr erlauben können. -/
theorem frage_friseur_hotel :
    zulaessig friseurHallenbadSonntag .nein (fun _ => .ja) none ⟨2027, 1, 3⟩ (10 * 60) none = some .nein ∧
    zulaessig friseurBahnhof .ja (fun k => if k = .angefuehrterOrt then .nein else .ja) none ⟨2027, 1, 3⟩ (10 * 60) none
      = some .nein ∧
    beschaeftigungNachVO .nein [] false = .offen := by decide

/-- **Frage:** Darf Ihr Chef am Sonntag Inventur machen lassen?
    **Antwort:** Nein, auf diese Verordnung kann er sich dafür nicht stützen. Sie erlaubt bestimmte Inventuren nur an Samstagen
    bis 20 Uhr. Ob ein anderer Grund gilt, sagt das Gesetz. -/
theorem frage_inventur_sonntag :
    ([inventurJahresende, inventurUebergabe, inventurBehoerde, inventurEreignis].map
      (fun p => zulaessig p .ja (fun _ => .ja) none ⟨2027, 1, 3⟩ (10 * 60) none))
      = [some .nein, some .nein, some .nein, some .nein] ∧
    beschaeftigungNachVO .nein [] false = .offen := by decide

/-- **Frage:** Sie arbeiten in einem Call Center. Darf man Sie dort am 6. Jänner beschäftigen?
    **Antwort:** Ja, für Notrufe, Aufträge, Anfragen und Informationen am Telefon zu gesetzlich erlaubten Tätigkeiten. Für
    anderes erlaubt es diese Zeile nicht. -/
theorem frage_callcenter_feiertag :
    zulaessig callCenter .ja (fun _ => .ja) none ⟨2027, 1, 6⟩ (10 * 60) none = some .ja ∧
    zulaessig callCenter .ja (fun _ => .nein) none ⟨2027, 1, 6⟩ (10 * 60) none = some .nein ∧
    zulaessig callCenter .nein (fun _ => .ja) none ⟨2027, 1, 6⟩ (10 * 60) none = some .nein := by decide

/-- **Frage:** Darf eine Fahrschule Sie am Samstagnachmittag Fahrstunden geben lassen?
    **Antwort:** Ja, bis 16 Uhr. Danach erlaubt die Zeile es nicht. Fällt ein Feiertag auf den Samstag, lässt der Text offen,
    ob das auch dann gilt. -/
theorem frage_fahrschule_samstag :
    zulaessig fahrschule .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ (15 * 60) none = some .ja ∧
    zulaessig fahrschule .ja (fun _ => .ja) none ⟨2027, 1, 2⟩ (16 * 60) none = some .nein ∧
    zulaessig fahrschule .ja (fun _ => .ja) none ⟨2027, 5, 1⟩ (10 * 60) none = some .offen := by decide

end AustrianLawLean.Fragen.SonntagsarbeitBranchen
