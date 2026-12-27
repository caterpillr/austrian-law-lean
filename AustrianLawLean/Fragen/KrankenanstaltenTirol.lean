import AustrianLawLean.TirKAG.Patient
import AustrianLawLean.TirKAG.Gebuehren
import AustrianLawLean.TirKAG.Betrieb

/-!
# Fragen: Spital in Tirol (Aufnahme, Entlassung, Akte, Gebühren)

Beispielfragen an die Module `TirKAG.Patient`, `TirKAG.Gebuehren` und `TirKAG.Betrieb`. Die Antworten gelten im Modell und für die
Tiroler Rechtslage am 7. Jänner 2026; Tatsachen und Wertungen (etwa ob eine Aufnahme dringend ist) sind vorgegeben. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KrankenanstaltenTirol

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Krankenanstalten

open AustrianLawLean.TirKAG.Patient in
/-- **Frage:** Ich bin in Tirol schwer verletzt und in Lebensgefahr, das öffentliche Spital ist voll. Muss es mich aufnehmen?
    **Antwort:** Ja. Wer wegen Lebensgefahr sofort behandelt werden muss, ist unabweisbar und muss aufgenommen werden (§ 33 Abs 2 und 4
    Tir KAG). Fehlt nur der Platz in der allgemeinen Gebührenklasse, ist die Person ohne Mehrkosten in die Sonderklasse aufzunehmen
    (§ 33 Abs 5). Angenommen ist, dass die Gefahr feststeht und die Anstalt öffentlich ist. -/
theorem frage_notfall :
    aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, false, .nein, false⟩ = .muss ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 7⟩ .oeffentlich true false = some true := by
  decide +kernel

open AustrianLawLean.TirKAG.Patient in
/-- **Frage:** Die Ärzte in einem Tiroler Spital sagen, dass mein Vater unheilbar krank ist, er braucht aber noch Pflege im Spital. Ist er trotzdem zu entlassen?
    **Antwort:** Ja, nach dem Wortlaut des Gesetzes. Wer sich im Lauf der Behandlung als unheilbar erweist, ist aus der Anstaltspflege zu
    entlassen (§ 35 Abs 3 Tir KAG). Das gilt für ein öffentliches Spital, wenn die Unheilbarkeit feststeht. Kann er nicht sich selbst
    überlassen werden, ist der Sozialhilfeträger rechtzeitig zu verständigen (§ 35 Abs 5). Das entfällt, wenn schon feststeht,
    dass Angehörige oder Nahestehende die Übernahme besorgen. -/
theorem frage_unheilbar :
    entlassung ⟨2026, 1, 7⟩ .oeffentlich .nein false true = .zuEntlassen ∧
      sozialhilfeVerstaendigen ⟨2026, 1, 7⟩ .oeffentlich .ja false = .ja ∧
      sozialhilfeVerstaendigen ⟨2026, 1, 7⟩ .oeffentlich .ja true = .nein := by
  decide +kernel

open AustrianLawLean.TirKAG.Patient in
/-- **Frage:** Darf mich ein Tiroler Spital entlassen, weil ich gegen die Hausordnung verstoßen habe?
    **Antwort:** Offen. § 35 Tir KAG nennt einen Verstoß gegen die Hausordnung nicht als Grund. Wer Spitalspflege braucht, nicht verlegt
    wird und nicht unheilbar ist, muss danach nicht entlassen werden. Auf eigenen Wunsch ist eine Entlassung möglich. Ob andere Regeln, etwa die
    Anstaltsordnung, eine Entlassung erlauben, ist damit nicht gesagt. -/
theorem frage_hausordnung :
    entlassung ⟨2026, 1, 7⟩ .oeffentlich .nein false false = .keinGrundInP35 := by
  decide +kernel

open AustrianLawLean.TirKAG.Patient in
/-- **Frage:** Ich bin am 15. März 2016 in einem Tiroler Spital geröntgt worden. Darf es die Röntgenbilder heute, am 16. März 2026, schon vernichten?
    **Antwort:** Das lässt sich nicht sagen. Die zehn Jahre sind abgelaufen, wenn man sie ab dem 15. März 2016 zählt (§ 15
    Abs 1 lit d Tir KAG). Ab welchem Tag sie laufen, sagt das Gesetz aber nicht. Es sagt auch nicht, ob das Spital danach vernichten
    darf. -/
theorem frage_roentgen :
    mindestfristAbgelaufen .befundhilfsmittel ⟨2016, 3, 15⟩ ⟨2026, 3, 16⟩ = .ja := by
  decide +kernel

open AustrianLawLean.TirKAG.Gebuehren in
/-- **Frage:** Meine Tochter hat beim Aufnehmen in einem öffentlichen Spital in Tirol für mich unterschrieben, dass ich die Sonderklasse bezahle. Ich hatte sie
    nicht bevollmächtigt. Bin ich daran gebunden?
    **Antwort:** Nein, aus dieser Unterschrift nicht. Angehörige binden Sie nur mit wirksamer Vertretungsmacht (VwGH Ra
    2018/11/0021). Anders wäre es bei einer gesetzlichen Vertretung oder wenn Sie nachträglich zustimmen. Dass Patienten die Gebühren
    zahlen müssen, bleibt davon unberührt (§ 43 Abs 1 Tir KAG). -/
theorem frage_tochter_unterschreibt :
    verpflichtetAusErklaerung ⟨2026, 1, 7⟩ .oeffentlich .angehoerigerOhneMacht false = .nein := by
  decide +kernel

open AustrianLawLean.TirKAG.Gebuehren in
/-- **Frage:** Der Rückstandsausweis eines öffentlichen Spitals in Tirol wurde mir am Montag, 2. März 2026 zugestellt. Ist mein Einspruch am 16. März noch
    rechtzeitig?
    **Antwort:** Ja. Die Frist von zwei Wochen läuft bis zum 16. März 2026 (§ 43 Abs 4 Tir KAG). Wird er erst am 17. März abgegeben oder abgeschickt, ist er verspätet. -/
theorem frage_einspruch_spital_tirol :
    einspruchRechtzeitig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ kalender2026 = .ja ∧
      einspruchRechtzeitig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ kalender2026 = .nein := by
  decide +kernel

open AustrianLawLean.TirKAG.Gebuehren in
/-- **Frage:** Die Rechnung eines öffentlichen Spitals in Tirol wurde mir am 2. März 2026 vorgeschrieben. Dürfen am 13. April schon Verzugszinsen verrechnet werden?
    **Antwort:** Nein. In Tirol sind Zinsen erst nach Ablauf von sechs Wochen ab Fälligkeit zulässig (§ 43 Abs 2 Tir KAG). Der 14. April
    ist der erste Tag dafür. Am 13. April ist es noch zu früh. -/
theorem frage_verzugszinsen :
    verzugszinsenZulaessig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .nein ∧ verzugszinsenZulaessig .oeffentlich ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .ja := by
  decide +kernel

open AustrianLawLean.TirKAG.Gebuehren in
/-- **Frage:** Ich begleite mein Kind in einem öffentlichen Spital in Tirol, ohne dass meine Anwesenheit für die Behandlung nötig ist, und bin von der
    Rezeptgebühr befreit. Muss ich für mich Begleitgebühr bezahlen?
    **Antwort:** Nein, wenn die Befreiung von der Rezeptgebühr auf besonderer sozialer Schutzbedürftigkeit beruht: Solche Begleitpersonen
    sind ausgenommen (§ 40a Abs 2 lit b Tir KAG). Angenommen ist, dass die Schutzbedürftigkeit feststeht. In den Fällen des § 34 Abs 2
    (Säugling und Mutter nur gemeinsam) wird ohnehin nur für den anstaltsbedürftigen Patienten verrechnet. -/
theorem frage_begleitgebuehr :
    begleitgebuehr ⟨2026, 1, 7⟩ .oeffentlich false .nein .ja = .nein := by
  decide +kernel

open AustrianLawLean.TirKAG.Betrieb in
/-- **Frage:** Eine private Klinik in Tirol will im Juni 2026 schließen. Reicht die Anzeige an die Landesregierung am 2. März?
    **Antwort:** Ja, wenn die Auflassung frühestens am 2. Juni 2026 beginnt: Die Auflassung ist drei Monate vorher anzuzeigen
    (§ 59 lit f Tir KAG). Eine Anzeige erst am 3. März wäre für den 2. Juni zu spät. -/
theorem frage_privatklinik :
    anzeigeRechtzeitig .privat .auflassung ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ kalender2026 = .ja ∧
      anzeigeRechtzeitig .privat .auflassung ⟨2026, 3, 3⟩ ⟨2026, 6, 2⟩ kalender2026 = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.KrankenanstaltenTirol
