import AustrianLawLean.GenG.Aufloesung
import AustrianLawLean.GenG.Aufsichtsrat
import AustrianLawLean.GenG.Errichtung
import AustrianLawLean.GenG.Generalversammlung
import AustrianLawLean.GenG.Rechnungswesen
import AustrianLawLean.GenG.Strafen
import AustrianLawLean.GenG.VereinWirdGenossenschaft
import AustrianLawLean.GenG.Vorstand

/-!
# Fragen: Eine Genossenschaft gründen und führen

Beispielfragen zum Genossenschaftsgesetz (Vertrag, Beitritt, Austritt, Vorstand, Aufsichtsrat, Generalversammlung, Jahresabschluss, Nachschuss, Auflösung, Umwandlung eines Vereins). Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Personen und Unternehmen sind erfunden. Keine Rechtsauskunft. Siehe README.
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

/-! ## Aufsichtsrat -/

open GenG.Aufsichtsrat in
/-- **Frage:** Am 1. Jänner 2024 hatte Ihre Genossenschaft 41 Beschäftigte, am 1. Jänner 2025 nur noch 30. Kann sie den Aufsichtsrat gleich abschaffen?
    **Antwort:** Nein. Wer am 1. Jänner mindestens 40 Beschäftigte hat, braucht drei Jahre lang einen Aufsichtsrat, hier von 2024 bis 2026. Erst am 1. Jänner 2027 wird wieder gezählt. (§ 24 Abs 2 GenG) -/
theorem frage_genossenschaft_aufsichtsrat_drei_jahre :
    pflichtImJahr 2024 (fun j => if j = 2024 then 41 else 30) 2026 = some true ∧ pflichtImJahr 2024 (fun j => if j = 2024 then 41 else 30) 2027 = some false := by
  decide

open GenG.Aufsichtsrat in
/-- **Frage:** Der Aufsichtsrat Ihrer Genossenschaft hat sechs Mitglieder. Drei kommen, eines lässt sich vertreten. Kann er entscheiden?
    **Antwort:** Ja, wenn nicht Vertrag, Generalversammlung oder Aufsichtsrat eine höhere Zahl verlangen. Die Hälfte der Mitglieder muss teilnehmen, und wer vertreten wird, zählt dabei nicht mit. Mit nur zwei Anwesenden und einer Vertretung ginge es nicht. (§ 24c Abs 4 und 7 GenG) -/
theorem frage_genossenschaft_aufsichtsrat_sitzung :
    beschlussfaehig 6 3 1 none = some true ∧ beschlussfaehig 6 2 1 none = some false := by
  decide

open GenG.Aufsichtsrat in
/-- **Frage:** Die Generalversammlung will einen früheren Obmann auf Schadenersatz klagen. Führt der Aufsichtsrat diesen Prozess?
    **Antwort:** Nein, der heutige Vorstand. Der Aufsichtsrat vertritt die Genossenschaft nur gegen Vorstandsmitglieder, die noch im Amt sind. (§ 25 GenG, OGH 7 Ob 704/87) -/
theorem frage_genossenschaft_klage_gegen_obmann :
    prozessvertretung (.gegenVorstandsmitglied false true) = .vorstand ∧ prozessvertretung (.gegenVorstandsmitglied true true) = .aufsichtsrat := by
  decide

/-! ## Generalversammlung -/

open GenG.Generalversammlung in
/-- **Frage:** Ihre Genossenschaft hat 95 Mitglieder, und der Vorstand will keine Versammlung einberufen. Können Sie eine erzwingen?
    **Antwort:** Ja, wenn mindestens zehn Mitglieder eine Eingabe unterschreiben, die Zweck und Gründe nennt. Der Vertrag kann eine andere Zahl vorsehen. Bleibt der Vorstand untätig, kann das Gericht auf Ihren Antrag Geldstrafen verhängen. (§ 29 GenG) -/
theorem frage_genossenschaft_versammlung_verlangen :
    eingabeWirkt 95 10 none true true = some .besteht ∧ eingabeWirkt 95 9 none true true = some .nichtGeregelt := by
  decide

open GenG.Generalversammlung in
/-- **Frage:** In der Versammlung schlägt jemand unter ‚Allfälliges‘ vor, das Lagerhaus zu verkaufen. Kann darüber gleich abgestimmt werden?
    **Antwort:** Nein. Entscheiden kann die Versammlung nur über das, was in der Einladung stand. Sie dürfen darüber reden und beschließen, dass dafür eine neue Versammlung einberufen wird. (§ 30 GenG) -/
theorem frage_genossenschaft_allfaelliges :
    kannGeschehen true false .nichtAngekuendigt = .ausgeschlossen ∧ kannGeschehen true false .ohneBeschluss = .besteht ∧ kannGeschehen true false .ausserordentlicheVersammlung = .besteht := by
  decide

open GenG.Generalversammlung ZPO.UebergangRegel in
/-- **Frage:** Von 200 Mitgliedern sind nur zwölf gekommen. Kann die Versammlung trotzdem entscheiden?
    **Antwort:** Nicht sofort, es müssten 20 sein. Nach einer halben Stunde geht es auch mit zwölf, über alles, was auf der Tagesordnung steht. Die Einladung muss darauf hinweisen, und der Vertrag darf es nicht ausschließen. (§§ 31, 32 GenG) -/
theorem frage_genossenschaft_zu_wenige_da :
    genugAnwesend (kt 2026 3 2) .gewoehnlich 200 12 none = some false ∧ nachWarten (kt 2026 3 2) .keine 30 true true = some .besteht ∧ nachWarten (kt 2026 3 2) .keine 30 true false = some .ausgeschlossen := by
  decide

open GenG.Generalversammlung ZPO.UebergangRegel in
/-- **Frage:** Die Versammlung hat beschlossen, dass alle Mitglieder höher haften oder höhere Geschäftsanteile zeichnen. Sie haben dagegen gestimmt. Kommen Sie davon los?
    **Antwort:** Ja, wenn Sie noch in der Versammlung zu Protokoll widersprochen haben, spätestens 14 Tage nach der Eintragung ins Protokollbuch kündigen und dann auch ausscheiden. Nur dagegen zu stimmen reicht nicht. Waren Sie weder dort noch vertreten, brauchen Sie keinen Widerspruch. (§ 33 Abs 4 GenG) -/
theorem frage_genossenschaft_hoehere_haftung :
    erhoehungGiltNicht (.dagegen true) (kt 2026 3 2) (some (kt 2026 3 16)) true = some .ja ∧ erhoehungGiltNicht (.dagegen false) (kt 2026 3 2) (some (kt 2026 3 16)) true = some .nein ∧ erhoehungGiltNicht (.dagegen true) (kt 2026 3 2) (some (kt 2026 3 16)) false = some .nein ∧
    erhoehungGiltNicht .abwesend (kt 2026 3 2) (some (kt 2026 3 16)) true = some .ja := by
  decide +kernel

open GenG.Generalversammlung in
/-- **Frage:** Nach dem Vertrag schließt die Generalversammlung Mitglieder aus. Jetzt hat Sie der Vorstand ausgeschlossen. Gilt das?
    **Antwort:** Nein. Der Vertrag nennt hier die Generalversammlung, der Vorstand darf Sie deshalb nicht ausschließen. Sieht der Vertrag eine Berufung vor, müssen Sie in der Regel zuerst berufen, bevor Sie klagen. (OGH RS0059729, RS0045598) -/
theorem frage_genossenschaft_ausschluss_durch_vorstand :
    ausschlussWirksam (ausschlussDurch false .generalversammlung .vorstand) .ja false false = .ausgeschlossen ∧ gerichtPrueft true false .nein = .ausgeschlossen ∧ gerichtPrueft true true .nein = .besteht := by
  decide

open GenG.Generalversammlung in
/-- **Frage:** Kann der Vertrag vorsehen, dass Mitglieder, die nur Geld anlegen, in der Generalversammlung keine Stimme haben?
    **Antwort:** Nein. Der Vertrag darf Stimmen verschieden gewichten, aber keiner Gruppe das Stimmrecht ganz nehmen. Auch ein Stimmrecht für nur wenige Fragen reicht nicht. (§ 27 Abs 2 GenG, OGH 6 Ob 246/22b) -/
theorem frage_genossenschaft_ohne_stimme :
    stimmklauselZulaessig .gruppeOhneStimme = .ausgeschlossen ∧ stimmklauselZulaessig .gruppeNurBeiWenigenFragen = .ausgeschlossen ∧ stimmklauselZulaessig .verschiedeneGewichtung = .besteht := by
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

/-! ## Auflösung -/

open GenG.Aufloesung ZPO.UebergangRegel in
/-- **Frage:** Ihre Genossenschaft löst sich auf. Sie haben 4.000 Euro eingezahlt, eine Kollegin 2.000 Euro. Nach den Schulden bleiben 3.000 Euro. Wie viel bekommen Sie und wann?
    **Antwort:** 2.000 Euro. Reicht das Geld nicht für alle Einzahlungen, wird im gleichen Verhältnis gekürzt, wenn der Vertrag nichts anderes sagt. Ihre Kollegin bekommt 1.000 Euro. Ausgezahlt wird erst, wenn seit der Eintragung der Auflösung im Firmenbuch ein Jahr vergangen ist. Ist sie am 2. März 2026 eingetragen, also frühestens am 3. März 2027. (§§ 48, 81 GenG) -/
theorem frage_genossenschaft_aufgeloest_geld_zurueck :
    rueckzahlung ⟨1000000, 700000, 0, [400000, 200000]⟩ false = some [200000, 100000] ∧
    verteilungErlaubt (kt 2026 3 2) (kt 2027 3 2) = some .ausgeschlossen ∧ verteilungErlaubt (kt 2026 3 2) (kt 2027 3 3) = some .nichtGeregelt := by
  decide +kernel

open GenG.Aufloesung in
/-- **Frage:** Ihre Genossenschaft wird abgewickelt. Darf der Vorstand das Grundstück einfach an einen Bekannten verkaufen?
    **Antwort:** Nein. Grundstücke müssen öffentlich versteigert werden, außer der Vertrag oder ein Beschluss der Genossenschaft erlaubt etwas anderes. (§ 44 Abs 2 GenG) -/
theorem frage_genossenschaft_grundstueck_verkaufen :
    werWickeltAb false false = .vorstand ∧ duerfen (.grundVerkaufen false false) = .ausgeschlossen ∧ duerfen (.grundVerkaufen false true) = .besteht := by
  decide

/-! ## Nachschuss und Austritt -/

open GenG.Nachschuss ZPO.UebergangRegel in
/-- **Frage:** Ihre Genossenschaft ist in Konkurs. Sie haben drei voll eingezahlte Anteile zu 100 Euro. Müssen Sie noch etwas zahlen?
    **Antwort:** Ja, wenn das Geld für die Gläubiger nicht reicht: bis zu 300 Euro, so viel wie Ihre Anteile. Der Vertrag kann mehr vorsehen, seit 2025 auch weniger oder gar nichts. Die Gläubiger selbst können von Ihnen nichts verlangen. (§§ 2, 76 GenG) -/
theorem frage_genossenschaft_konkurs_nachschuss :
    zahlung (kt 2026 3 2) true 100000 0 3 10000 .standard = some ⟨0, 30000⟩ ∧ zahlung (kt 2026 3 2) true 100000 0 3 10000 .ausgeschlossen = some ⟨0, 0⟩ ∧
    zahlung (kt 2026 3 2) true 100000 0 3 10000 (.betragJeAnteil 25000) = some ⟨0, 75000⟩ ∧ zahlung (kt 2026 3 2) true 100000 0 3 10000 (.betragJeAnteil 5000) = some ⟨0, 15000⟩ ∧
    regelZulaessig (kt 2024 12 31) .nein 10000 (.betragJeAnteil 5000) = some .ausgeschlossen ∧ regelZulaessig (kt 2025 1 1) .nein 10000 (.betragJeAnteil 5000) = some .besteht ∧ glaeubigerGegenMitglied (kt 2026 3 2) = some .ausgeschlossen := by
  decide

open GenG.Nachschuss ZPO.UebergangRegel in
/-- **Frage:** Sie kündigen Ihre Mitgliedschaft am 10. Dezember 2026. Das Geschäftsjahr ist das Kalenderjahr. Wann sind Sie draußen?
    **Antwort:** In der Regel erst am 31. Dezember 2027. Die Kündigung muss mindestens vier Wochen vor dem Ende des Geschäftsjahrs da sein, für 2026 also spätestens am 3. Dezember. Der Vertrag kann eine längere Frist verlangen. (§ 77 GenG) -/
theorem frage_genossenschaft_zu_spaet_gekuendigt :
    austrittZum (kt 2026 12 31) (kt 2026 12 10) 0 = some ⟨2027, 12, 31⟩ ∧ austrittZum (kt 2026 12 31) (kt 2026 12 3) 0 = some ⟨2026, 12, 31⟩ ∧ austrittZum (kt 2026 12 31) (kt 2026 12 3) 8 = some ⟨2027, 12, 31⟩ := by
  decide +kernel

open GenG.Nachschuss ZPO.UebergangRegel in
/-- **Frage:** Sie sind aus der Genossenschaft ausgetreten. Kann sie von Ihnen noch einen Nachschuss verlangen?
    **Antwort:** Ja, wenn der Vertrag den Nachschuss nicht ausschließt: noch drei Jahre lang, wenn sie in Konkurs geht oder abgewickelt wird. Sie zahlen höchstens so viel, wie die Genossenschaft laut Bilanz des Jahres, in dem Sie ausgeschieden sind, insgesamt an Schulden hatte. Die drei Jahre beginnen erst, wenn Ihr Ausscheiden im Register der Mitglieder steht. Bei einem Eintrag am 4. Jänner 2027 enden sie am 4. Jänner 2030. Fragen Sie daher nach, ob Sie ausgetragen sind. (§ 78 GenG) -/
theorem frage_genossenschaft_nachhaftung :
    verjaehrt true (some (kt 2027 1 4)) none (kt 2030 1 4) false = some .nein ∧ verjaehrt true (some (kt 2027 1 4)) none (kt 2030 1 5) false = some .ja ∧ verjaehrt true none none (kt 2030 1 5) false = some .nein ∧
    nachschussNachAusscheiden (kt 2026 12 31) 10 10000 40000 .ausgeschlossen = some 0 ∧ nachschussNachAusscheiden (kt 2026 12 31) 10 10000 40000 .standard = some 40000 := by
  decide +kernel

open GenG.Nachschuss in
/-- **Frage:** Können Sie Ihren Anteil an der Genossenschaft Ihrer Schwester übertragen?
    **Antwort:** Ja, wenn der Vorstand zustimmt. Der Vertrag kann es leichter machen oder ganz ausschließen. Zahlt Ihre Schwester später in einem Konkurs oder bei einer Abwicklung den Nachschuss nicht, müssen Sie noch einspringen, solange er nicht verjährt ist. (§ 83 GenG) -/
theorem frage_genossenschaft_anteil_uebertragen :
    uebertragbar .nichts true = .besteht ∧ uebertragbar .nichts false = .ausgeschlossen ∧ uebertragbar .ausgeschlossen true = .ausgeschlossen ∧ uebertragbar .ohneBewilligung false = .besteht ∧
    uebertraegerZahlt true 30000 .nein .nein = .besteht ∧ uebertraegerZahlt true 30000 .nein .ja = .nichtGeregelt := by
  decide

open GenG.Strafen ZPO.UebergangRegel in
/-- **Frage:** Der Vorstand lässt Sie das Mitgliederregister nicht ansehen. Kann ihn jemand dazu zwingen?
    **Antwort:** Ja, das Firmenbuchgericht, mit einer Strafe bis zu 3.600 Euro. Hilft das nicht, muss es nach zwei Monaten eine weitere verhängen. (§ 14 Abs 2, § 87 Abs 1 GenG, § 24 Abs 2 FBG) -/
theorem frage_genossenschaft_register_verweigert :
    strafbar (kt 2026 9 1) .einsichtInsRegister .gesetzlicherVertreter = some .besteht ∧ zwangsstrafeErlaubt (kt 2026 9 1) .klein 1 360000 = some .besteht ∧ zwangsstrafeErlaubt (kt 2026 9 1) .klein 1 360001 = some .ausgeschlossen ∧
    weitereStrafe (kt 2026 9 1) (kt 2026 10 5) (kt 2026 12 10) none = some .besteht ∧ weitereStrafe (kt 2026 9 1) (kt 2026 10 5) (kt 2026 12 4) none = some .nichtGeregelt := by
  decide +kernel

/-! ## Vom Verein zur Genossenschaft -/

open GenG.VereinWirdGenossenschaft ZPO.UebergangRegel in
/-- **Frage:** Ihr Verein betreibt einen Dorfladen und will Genossenschaft werden. Muss er sich dafür auflösen und neu gründen?
    **Antwort:** Nein, seit 2025 nicht mehr. Die Mitgliederversammlung beschließt die Umwandlung mit mindestens so vielen Stimmen, wie sie für die Auflösung bräuchte. Mit der Eintragung im Firmenbuch ist der Verein eine Genossenschaft. (§ 91a GenG, § 30a VerG) -/
theorem frage_verein_wird_genossenschaft :
    weg (kt 2026 3 2) false = some .genossenschaftsgesetz ∧ mehrheitErreicht 39 40 none = some .ausgeschlossen ∧ mehrheitErreicht 40 40 none = some .besteht ∧ istGenossenschaft (some (kt 2026 3 2)) false (kt 2026 3 2) = true := by
  decide

open GenG.VereinWirdGenossenschaft in
/-- **Frage:** Ihr Verein hat 50.000 Euro, seine 100 Mitglieder haben immer nur Mitgliedsbeiträge gezahlt. Kann er das Geld bei der Umwandlung als Geschäftsanteile auf sie aufteilen?
    **Antwort:** Nein. Die Anteile dürfen zusammen nicht mehr wert sein, als die Mitglieder in Einmalzahlungen eingelegt haben, und Beiträge zählen nicht dazu. Die 50.000 Euro kommen in eine gebundene Rücklage. (§ 91a Abs 3 GenG) -/
theorem frage_verein_vermoegen_aufteilen :
    anteilErlaubt 5000000 (List.replicate 100 0) 50000 = some .ausgeschlossen ∧ ruecklage 5000000 (List.replicate 100 0) = 5000000 := by
  decide +kernel

open GenG.VereinWirdGenossenschaft ZPO.UebergangRegel in
/-- **Frage:** Ihr Verein ist seit 2. März 2026 eine Genossenschaft. Sie waren bei der Abstimmung nicht dabei und wollen nicht mitmachen. Kommen Sie noch hinaus?
    **Antwort:** Ja, bis 2. September 2026. Sie haben nicht zugestimmt und können sechs Monate ab der Eintragung austreten. Ihre Mitgliedschaft gilt dann als am 2. März beendet. (§ 91a Abs 7 GenG) -/
theorem frage_verein_umwandlung_austreten :
    austrittErlaubt (kt 2026 3 2) (kt 2026 9 2) false = some .besteht ∧ austrittErlaubt (kt 2026 3 2) (kt 2026 9 3) false = some .nichtGeregelt ∧ mitgliedschaftEndet (kt 2026 3 2) (kt 2026 9 2) false = some ⟨2026, 3, 2⟩ := by
  decide +kernel

end AustrianLawLean.Fragen.Genossenschaften
