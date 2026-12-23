import AustrianLawLean.EuWO.Wahlrecht
import AustrianLawLean.EuWO.Wahlvorschlag
import AustrianLawLean.EuWO.Mandatsverteilung

/-!
# Fragen: Europawahl

Beispielfragen an die Module zur Europawahlordnung (`EuWO/Wahlrecht.lean`, `EuWO/Wahlvorschlag.lean`,
`EuWO/Mandatsverteilung.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.Europawahl

/-! ## Wählen und kandidieren -/

open EuWO.Wahlrecht in
/-- **Frage:** Meine Tochter ist Österreicherin, lebt in Linz und wird am 11. Juni 2029 sechzehn. Darf sie bei einer
    Europawahl am Sonntag, 10. Juni 2029 wählen?
    **Antwort:** Nein, wahlberechtigt ist nur, wer am Tag der Wahl das 16. Lebensjahr vollendet hat (§ 10 EuWO,
    Art 23a Abs 1 B-VG); wer am 10. Juni 2013 geboren ist, darf wählen (Lesart des Modells: das Lebensjahr ist mit
    dem Beginn des Geburtstags vollendet). Angenommen: Stichtag 20. März 2029, kein Ausschluss vom Wahlrecht. -/
theorem frage_sechzehn :
    wahlberechtigt (inlaenderin ⟨2013, 6, 11⟩) stichtag2029 wahltag2029 = false ∧
    wahlberechtigt (inlaenderin ⟨2013, 6, 10⟩) stichtag2029 wahltag2029 = true := by
  decide

open EuWO.Wahlrecht in
/-- **Frage:** Ich bin Staatsangehörige eines anderen EU-Mitgliedstaats, 39 Jahre alt und lebe mit Hauptwohnsitz in
    Wien. Darf ich bei der Europawahl in Österreich wählen und kandidieren, und bei der Nationalratswahl?
    **Antwort:** Ja bei der Europawahl, wenn Sie nach § 5 EuWEG in die Europa-Wählerevidenz eingetragen werden können
    (Antrag, Identitätsausweis, förmliche Erklärung): Dann sind Sie wahlberechtigt (§ 10 EuWO) und wählbar (§ 29
    EuWO); als Bewerberin müssen Sie zudem bis zum 44. Tag vor der Wahl, 17 Uhr, die förmliche Erklärung nach § 31
    Abs 3 EuWO abgeben (im Modell nicht geprüft). Bei der Nationalratswahl nein, dort braucht es die österreichische
    Staatsbürgerschaft (§ 21 NRWO). Angenommen: kein Ausschluss vom Wahlrecht oder von der Wählbarkeit. -/
theorem frage_unionsbuergerin :
    wahlberechtigt unionsbuergerin stichtag2029 wahltag2029 = true ∧
    waehlbar unionsbuergerin stichtag2029 wahltag2029 = true ∧
    NRWO.Wahlrecht.wahlberechtigt ⟨false, 39, false⟩ = false := by
  decide

/-! ## Wahlvorschlag -/

open EuWO.Wahlvorschlag in
/-- **Frage:** Unsere Liste hat 2 599 gültige Unterstützungserklärungen und die Unterschriften von zwei
    Abgeordneten zum Nationalrat, rechtzeitig vorgelegt, Kostenbeitrag bezahlt. Bekommen wir eine Nachfrist?
    **Antwort:** Nein, der Wahlvorschlag ist zurückzuweisen (§ 34 Abs 3 EuWO): Es braucht drei Abgeordnete oder ein
    Mitglied des Europäischen Parlaments oder 2 600 Erklärungen; das Modell zählt die Wege nicht zusammen (Lesart
    des „oder“ in § 30 Abs 2). Eine Frist zur Verbesserung wie bei der Bundespräsidentenwahl (§ 8 Abs 3 BPräsWG)
    sieht die EuWO nicht vor; verbessert werden kann nur innerhalb der Vorlagefrist (§ 30 Abs 1 Satz 2; ob fehlende
    Unterstützungserklärungen ein „offensichtlicher Mangel“ in diesem Sinn sind, sagt das Modell nicht). Angenommen:
    Die Zahlen gelten bei Ablauf der Vorlagefrist. -/
theorem frage_2599 :
    pruefen { musterVorschlag with unterstuetzung := ⟨2, 0, 2599⟩ } = .zurueckweisenUnterstuetzung ∧
    pruefen { musterVorschlag with unterstuetzung := ⟨3, 0, 0⟩ } = .entspricht := by
  decide

/-! ## Mandate und Vorzugsstimmen -/

open EuWO.Mandatsverteilung NRWO.Mandatsverteilung in
/-- **Frage:** Eine Partei hat bei der Europawahl mehr als 4 % der gültigen Stimmen. Bekommt sie damit sicher ein
    Mandat?
    **Antwort:** Nein. Über der Sperrklausel (§ 77 Abs 2 EuWO) ist sie, aber die Mandate verteilt § 77 Abs 4 bis 6
    nach der Wahlzahl; bei 20 Mandaten sichert mehr als ein Einundzwanzigstel der Stimmen aller Parteien über der
    Sperrklausel ein Mandat (`mandat_sicher_europawahl`), weniger reicht nicht in jedem Fall. Beispiel: mit 100 von
    2 101 Stimmen (4,76 %) gegen eine Partei mit 2 001 kein Mandat, mit 101 Stimmen eines. Angenommen: 20 zu wählende
    Mitglieder. -/
theorem frage_vier_prozent :
    ueberVierProzent 100 2101 = true ∧
    dhondtListe 2 20 (teilnehmend 2 (zweiParteien 100)) = [20, 0] ∧
    dhondtListe 2 20 (teilnehmend 2 (zweiParteien 101)) = [19, 1] := by
  decide

open EuWO.Mandatsverteilung in
/-- **Frage:** Ich stehe auf Platz 4 der Liste meiner Partei. Die Partei hat 1 000 000 Stimmen und bekommt ein
    Mandat; ich habe 60 000 Vorzugsstimmen, mehr als jeder andere auf der Liste. Bekomme ich das Mandat?
    **Antwort:** Ja. Mit mindestens 5 % der Stimmen der Partei (hier 50 000) wird das Mandat zuerst nach den
    Vorzugsstimmen zugewiesen (§ 77 Abs 7 EuWO), gleich auf welchem Listenplatz. Mit 49 999 Vorzugsstimmen ginge es
    an den Listenersten, wenn auch sonst niemand die Schwelle erreicht (§ 77 Abs 8). -/
theorem frage_vorzugsstimmen :
    gewaehlte 1000000 1 [30000, 20000, 0, 60000] = [3] ∧
    gewaehlte 1000000 1 [30000, 20000, 0, 49999] = [0] := by
  decide

open EuWO.Wahlvorschlag in
/-- **Frage:** Das Ergebnis der Europawahl wurde am Mittwoch, 27. Juni 2029 verlautbart. Wir haben unsere Anfechtung
    am 4. Juli zur Post gegeben, sie kam am 5. Juli beim Verfassungsgerichtshof an. Ist das rechtzeitig?
    **Antwort:** Nein. Die Anfechtung muss innerhalb einer Woche vom Tag der Verlautbarung erhoben werden (§ 80
    EuWO), die Tage des Postlaufs werden in die Frist eingerechnet (§ 84 Abs 2); letzter Tag war der 4. Juli. Dass
    es auf das Einlangen beim VfGH ankommt, ist eine Lesart des Modells; zur gleich gebauten Regel der NRWO hat der
    VfGH so entschieden (WI11/2022). Die vier Wochen des § 68
    VfGG gelten für die Europawahl nicht (VfGH WI-8/04). Angenommen: Sie vertreten einen veröffentlichten
    Wahlvorschlag und rügen nicht die ziffernmäßigen Ermittlungen. -/
theorem frage_anfechtung :
    anfechtungRechtzeitig (AVG.Fristen.tagNr 2029 6 27) (AVG.Fristen.tagNr 2029 7 5) = false ∧
    anfechtungRechtzeitig (AVG.Fristen.tagNr 2029 6 27) (AVG.Fristen.tagNr 2029 7 4) = true := by
  decide

open EuWO.Wahlvorschlag in
/-- **Frage:** Ich vertrete eine Partei. Das Ergebnis wurde am Mittwoch, 27. Juni 2029 verlautbart, wir halten die
    Stimmenzählung für falsch, haben am 30. Juni Einspruch bei der Bundeswahlbehörde erhoben, und ihr Bescheid wurde uns
    am 16. Juli zugestellt. Ist unsere Anfechtung noch rechtzeitig, wenn sie am 23. Juli beim VfGH einlangt?
    **Antwort:** Offen. Der VfGH schreibt, dass bei einer Anfechtung, die auf den Bescheid gegründet wird, die Woche des § 80
    EuWO mit der Zustellung beginnt (VfGH WI2/2014, § 68 Abs 1 VfGG); der Satz trug die Entscheidung dort aber nicht. Nach dem
    Wortlaut des § 80 allein, „Innerhalb einer Woche vom Tag der Verlautbarung“, wäre die Anfechtung verspätet. Sicher gewahrt
    wäre die Frist nur bei einer Anfechtung binnen einer Woche ab der Verlautbarung; hier kam der Bescheid erst danach, und vor
    dem Bescheid hält das Modell die Rüge der Stimmenzählung für unzulässig (Analogie zu VfGH WI-1/87). Andere Rügen wären am
    23. Juli verspätet. Angenommen: Ihr Einspruch rügt denselben Punkt wie die Anfechtung, ist hinlänglich begründet und wurde
    abgewiesen; die Verlautbarung wurde nicht widerrufen. -/
theorem frage_anfechtung_nach_einspruch :
    befund (AVG.Fristen.tagNr 2029 6 27) (AVG.Fristen.tagNr 2029 7 23) (.ziffernmaessig musterWeg) = .offen ∧
    befund (AVG.Fristen.tagNr 2029 6 27) (AVG.Fristen.tagNr 2029 7 23) .sonstige = .verspaetet := by
  decide

open EuWO.Wahlvorschlag in
/-- **Frage:** Wir halten die Stimmenzählung für falsch. Können wir ohne Einspruch gleich binnen einer Woche nach der
    Verlautbarung am 27. Juni 2029 den VfGH anrufen?
    **Antwort:** Nein, im Modell nicht: Für die ziffernmäßigen Ermittlungen sieht § 79 EuWO den Einspruch vor, den der
    VfGH als Instanzenzug ansieht (WI2/2014). Dass die Anfechtung ohne Einspruch unzulässig ist, ist eine Analogie zu
    VfGH WI-1/87 (Nationalratswahl). Angenommen: Das Ergebnis wurde auch nicht durch das Rechtsmittel eines anderen
    verändert; dann wäre binnen einer Woche nach der neuen Verlautbarung offen, ob die Anfechtung zulässig ist. -/
theorem frage_ohne_einspruch :
    befund (AVG.Fristen.tagNr 2029 6 27) (AVG.Fristen.tagNr 2029 7 4)
      (.ziffernmaessig { musterWeg with einspruch := none, zustellung := none }) = .instanzenzugNichtErschoepft := by
  decide

open EuWO.Wahlvorschlag in
/-- **Frage:** Ich wurde als angeblich nicht wählbar von der Parteiliste gestrichen. Kann ich die Europawahl selbst
    anfechten, auch wenn unser Vertreter das nicht tut?
    **Antwort:** Offen. § 67 Abs 2 VfGG gibt dem Wahlwerber, dem die Wählbarkeit rechtswidrig aberkannt worden sein
    soll, ein eigenes Recht; § 80 EuWO nennt nur den Vertreter. Eine Entscheidung zur Europawahl wurde nicht gefunden.
    Angenommen: Die Streichung erfolgte nach § 34 Abs 3 Satz 2 EuWO. -/
theorem frage_wahlwerber : wahlwerberLegitimation .gestrichenNichtWaehlbar = .offen := by
  decide

end AustrianLawLean.Fragen.Europawahl
