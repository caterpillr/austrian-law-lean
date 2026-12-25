import AustrianLawLean.GenG.Errichtung
import AustrianLawLean.GenG.Rechnungswesen
import AustrianLawLean.GenG.Vorstand

/-!
# Fragen: Eine Genossenschaft gründen und führen

Beispielfragen zum Genossenschaftsgesetz (Vertrag, Beitritt, Austritt, Vorstand, Vertretung, Haftung, Jahresabschluss). Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Personen und Unternehmen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Genossenschaften

/-! ## Gründen und beitreten -/

open GenG.Errichtung ZPO.UebergangRegel in
/-- **Frage:** Sie bestellen für Ihre neue Genossenschaft schon Waren, die Eintragung ins Firmenbuch kommt erst nächste Woche. Haften Sie selbst?
    **Antwort:** Ja. Vor der Eintragung gibt es die Genossenschaft noch nicht. Wer in ihrem Namen handelt, haftet persönlich, mehrere gemeinsam für alles. (§ 8 GenG) -/
theorem frage_genossenschaft_vor_eintragung :
    handelnderHaftet true (kt 2026 3 2) (some (kt 2026 3 9)) = .besteht ∧ rechtsperson (kt 2026 3 2) (some (kt 2026 3 9)) = .ausgeschlossen ∧ handelnderHaftet true (kt 2026 3 10) (some (kt 2026 3 9)) = .nichtGeregelt := by
  decide

open GenG.Errichtung in
/-- **Frage:** Der Obmann der Einkaufsgenossenschaft nimmt Sie am Telefon auf. Sind Sie jetzt Mitglied?
    **Antwort:** Nein. Sie müssen Ihren Beitritt schriftlich erklären. Nimmt die Genossenschaft die Erklärung an, sind Sie Mitglied. (§ 3 Abs 2 GenG) -/
theorem frage_genossenschaft_beitritt :
    mitglied false true = .ausgeschlossen ∧ mitglied true true = .besteht := by
  decide

open GenG.Errichtung ZPO.UebergangRegel in
/-- **Frage:** Im Vertrag Ihrer neuen Genossenschaft steht nichts zur Haftung der Mitglieder. Muss es hinein?
    **Antwort:** Nein, nicht mehr. Seit 2025 muss der Vertrag dazu nur etwas sagen, wenn die Mitglieder mehr, weniger oder gar nicht haften sollen als im Gesetz vorgesehen. Bis Ende 2024 war die Angabe Pflicht. (§ 5 Z 12 GenG) -/
theorem frage_genossenschaft_haftung_im_vertrag :
    fehlendeVertragspunkte (kt 2026 3 2) (alleVertragspunkte.erase .haftung) false false = some [] ∧ fehlendeVertragspunkte (kt 2026 3 2) (alleVertragspunkte.erase .haftung) false true = some [.haftung] ∧
    fehlendeVertragspunkte (kt 2024 12 31) (alleVertragspunkte.erase .haftung) false false = some [.haftung] := by
  decide

open GenG.Errichtung ZPO.UebergangRegel in
/-- **Frage:** Sie treten aus der Genossenschaft aus und haben 8.000 Euro Guthaben. Im Vertrag steht ein Sockelbetrag von 90.000 Euro. Bekommen Sie Ihr Geld gleich?
    **Antwort:** Nein. Austreten können Sie nur zum Ende des Geschäftsjahrs, mit mindestens vier Wochen Kündigungsfrist. Ausgezahlt wird frühestens ein Jahr nach dem Ende dieses Geschäftsjahrs, nach einem Austritt Ende 2026 also ab 1. Jänner 2028. Wegen des Sockelbetrags kann es auch dann nur ein Teil sein: War das Kapital 100.000 Euro und treten Mitglieder mit zusammen 40.000 Euro aus, sind für Sie 2.000 Euro frei. (§ 5a Abs 2, §§ 77, 79 GenG) -/
theorem frage_genossenschaft_sockelbetrag :
    auszahlungErlaubt (kt 2026 12 31) (kt 2027 12 31) = some .ausgeschlossen ∧ auszahlungAb (kt 2026 12 31) = ⟨2028, 1, 1⟩ ∧ auszahlbarerTeil 10000000 9000000 4000000 800000 = some 200000 := by
  decide +kernel

open GenG.Errichtung in
/-- **Frage:** Kann Ihre Nachbarin nachsehen, ob Sie Mitglied der Genossenschaft sind und wie viele Anteile Sie haben?
    **Antwort:** Ja. Die Genossenschaft muss an ihrem Sitz ein Register führen, und das Gesetz lässt es jeden einsehen. (§ 14 GenG) -/
theorem frage_genossenschaft_register :
    einsicht .irgendjemand = .besteht := by
  decide

/-! ## Vorstand -/

open GenG.Vorstand ZPO.UebergangRegel in
/-- **Frage:** Sie sind im Vorstand, und die Generalversammlung will Sie ohne jeden Grund abberufen. Darf sie das?
    **Antwort:** Ja, jederzeit. Der Vertrag kann nur den Aufsichtsrat an einen wichtigen Grund binden, nicht die Generalversammlung. Was Ihnen aus dem Anstellungsvertrag zusteht, bleibt Ihnen. (§ 15 Abs 2 und 3 GenG) -/
theorem frage_genossenschaft_vorstand_abberufen :
    abberufungErlaubt (kt 2026 3 2) ⟨true, true, true⟩ .generalversammlung .nein = some .besteht ∧ abberufungErlaubt (kt 2026 3 2) ⟨true, true, true⟩ .aufsichtsrat .nein = some .ausgeschlossen := by
  decide

open GenG.Vorstand ZPO.UebergangRegel in
/-- **Frage:** Ihre GmbH ist Mitglied einer Genossenschaft. Können Sie als Geschäftsführerin in den Vorstand gewählt werden, ohne selbst Mitglied zu sein?
    **Antwort:** Ja. Die GmbH selbst kann nicht in den Vorstand, wohl aber jemand, der sie vertritt. Sind Sie nicht mehr Geschäftsführerin, endet auch die Funktion im Vorstand. (§ 15 Abs 1 GenG) -/
theorem frage_genossenschaft_geschaeftsfuehrerin_im_vorstand :
    waehlbar (kt 2026 3 2) true .vertretungsbefugtesOrgan = some .besteht ∧ waehlbar (kt 2026 3 2) false .mitglied = some .ausgeschlossen ∧ funktionEndet .vertretungsbefugtesOrgan false true false = .besteht := by
  decide

open GenG.Vorstand in
/-- **Frage:** Der Vorstand hat drei Mitglieder, im Vertrag steht nichts zur Vertretung. Zwei unterschreiben einen Mietvertrag. Gilt er?
    **Antwort:** Noch nicht. Ohne andere Regel im Vertrag müssen alle drei handeln. Er gilt aber, wenn die zwei zu diesem Geschäft ermächtigt waren oder das dritte Mitglied zustimmt. (§ 17 GenG) -/
theorem frage_genossenschaft_zwei_von_drei :
    wirksamVertreten .gesetzlich ⟨3, 2, false, false⟩ .nein .gewoehnlich = some .ausgeschlossen ∧ wirksamVertreten .gesetzlich ⟨3, 2, false, false⟩ .ja .gewoehnlich = some .besteht ∧ wirksamVertreten (.gemeinsam 2) ⟨3, 2, false, false⟩ .nein .gewoehnlich = some .besteht := by
  decide

open GenG.Vorstand in
/-- **Frage:** Der Vorstand kauft einen Lieferwagen, obwohl die Generalversammlung das verboten hat. Muss die Genossenschaft zahlen?
    **Antwort:** Ja, wenn der Händler davon nichts wusste und nichts merken musste. Wusste er davon, kann sich die Genossenschaft auf das Verbot berufen. Der Vorstand haftet ihr für den Schaden, wenn ihn ein Verschulden trifft. (§ 19, § 23 GenG) -/
theorem frage_genossenschaft_verbotener_kauf :
    internGrenzeWirkt .genossenschaft .nein = .ausgeschlossen ∧ internGrenzeWirkt .genossenschaft .ja = .besteht ∧ intern .generalversammlung = .besteht ∧ haftet .ja .ja .ja .eigener = .besteht := by
  decide

/-! ## Jahresabschluss und Berichte -/

open GenG.Rechnungswesen ZPO.UebergangRegel in
/-- **Frage:** Das Geschäftsjahr Ihrer Genossenschaft ist das Kalenderjahr. Bis wann muss der Vorstand den Abschluss für 2026 fertig haben?
    **Antwort:** Bis 31. Mai 2027. Er hat die ersten fünf Monate Zeit, für den Abschluss und für einen Bericht, der auch sagt, ob die Genossenschaft ihren Zweck erfüllt hat. (§ 22 Abs 2 GenG) -/
theorem frage_genossenschaft_abschluss :
    abschlussRechtzeitig (kt 2027 1 1) (kt 2027 5 31) = some .ja ∧ abschlussRechtzeitig (kt 2027 1 1) (kt 2027 6 1) = some .nein ∧ pflichtangaben.contains .erfuellungDesZwecks = true := by
  decide +kernel

open GenG.Rechnungswesen ZPO.UebergangRegel in
/-- **Frage:** Ihre Genossenschaft hat 25 Beschäftigte und freiwillig einen Aufsichtsrat. Muss der Vorstand ihm jedes Quartal berichten?
    **Antwort:** Nein, das Gesetz verlangt es erst, wenn bei der letzten Zählung zum 1. Jänner mindestens 40 dauernd beschäftigt waren. Der Aufsichtsrat kann aber selbst jederzeit einen Bericht verlangen. (§ 22 Abs 3, § 24e Abs 1 GenG) -/
theorem frage_genossenschaft_quartalsbericht :
    geschuldet (kt 2026 3 2) .quartalsbericht 25 .nein = some .nichtGeregelt ∧ geschuldet (kt 2026 3 2) .quartalsbericht 40 .nein = some .besteht := by
  decide

end AustrianLawLean.Fragen.Genossenschaften
