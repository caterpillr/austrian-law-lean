import AustrianLawLean.VbVG.Verantwortlichkeit
import AustrianLawLean.VbVG.Geldbusse
import AustrianLawLean.VbVG.Ruecktritt

/-!
# Fragen: Verbandsverantwortlichkeit

Beispielfragen an die Module von AP 40. Die Antworten gelten im Modell (siehe Dateikopf der Module).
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
    Tagessätze (§ 4 Abs 3 VbVG). Der Tagessatz liegt bei einem Drittel unter bis einem Drittel über dem 360.
    Teil des Jahresertrags (10 000 Euro), also zwischen 6 666 und 13 333 Euro (§ 4 Abs 4), höchstens
    also etwa 933 000 Euro. -/
theorem frage_hoechstbusse :
    hoechstzahl (.freiheitsstrafeMonate 0 24) = some 70 ∧
    tagessatzSpanne 360000000 false = (666666, 1333333) ∧
    hoechstbusse (.freiheitsstrafeMonate 0 24) 360000000 false = some (70 * 1333333) := by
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

end AustrianLawLean.Fragen.Verband
