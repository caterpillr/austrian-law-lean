import AustrianLawLean.IO.Anfechtungsanspruch
import AustrianLawLean.IO.BestandArbeitsvertrag
import AustrianLawLean.IO.Vertragserfuellung

/-!
# Fragen: Verträge und Rückforderungen in der Insolvenz

Beispielfragen zu §§ 21 bis 43 IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzVertraegeAnfechtung

open _root_.AustrianLawLean.IO
open Grundlagen (Datum)

/-- **Frage:** Ich habe eine Küche um 10.000 Euro bestellt und 4.000 Euro angezahlt. Vor der Lieferung wurde das Küchenstudio insolvent. Bekomme ich die Küche oder mein Geld?
    **Antwort:** Das entscheidet der Insolvenzverwalter: Er kann liefern und den Rest verlangen, oder vom Vertrag zurücktreten (§ 21 Insolvenzordnung). Tritt er zurück, müssen Sie nichts mehr zahlen; die Anzahlung und einen Schaden melden Sie als Insolvenzforderung an, davon bekommen Sie nur die Quote.
    Sie müssen nicht endlos warten. Ist die Lieferung schon überfällig, fordern Sie den Verwalter schriftlich auf, sich zu entscheiden: Er muss das unverzüglich tun, spätestens nach fünf Arbeitstagen. Sonst können Sie beim Insolvenzgericht beantragen, dass es ihm eine Frist setzt. Schweigt er bis zum Ende der Frist, gilt das als Rücktritt. Verwaltet sich der Betrieb laut Edikt selbst (Eigenverwaltung), richten Sie die Aufforderung an den Betrieb: Er entscheidet dann selbst, für einen Rücktritt braucht er die Genehmigung des Sanierungsverwalters (§ 171). -/
theorem frage_anzahlung_kueche :
    Vertragserfuellung.wahlrecht .austausch .nein .nein = .besteht ∧ Vertragserfuellung.stand .keine (.keine ⟨2027, 3, 1⟩) = .schwebt ∧ Vertragserfuellung.stand (.sachleistung ⟨2027, 1, 11⟩ .ja) (.keine ⟨2027, 1, 19⟩) = .zurueckgetreten ∧ Vertragserfuellung.stand (.gericht ⟨2027, 2, 15⟩) (.keine ⟨2027, 2, 16⟩) = .zurueckgetreten := by
  decide +kernel

/-- **Frage:** Über meine Firma wurde am 12. November 2026 ein Insolvenzverfahren eröffnet, der Betrieb läuft weiter. Unser Softwareanbieter will jetzt kündigen, weil die Rechnung vom September offen ist. Darf er das?
    **Antwort:** In der Regel nicht, wenn das den Weiterbetrieb gefährden könnte. Bis 12. Mai 2027 darf er nur aus wichtigem Grund auflösen, und alte Rückstände von vor der Eröffnung sind keiner (§ 25a Insolvenzordnung). Bezahlen Sie neue Rechnungen nicht, kann das aber ein wichtiger Grund sein.
    Ausnahmen gelten für Arbeitsverträge, für die Auszahlung von Krediten und wenn die Kündigung unerlässlich ist, um schwere Nachteile vom Anbieter abzuwenden. Eine Klausel, dass der Vertrag bei Insolvenz endet, ist in der Regel unwirksam (§ 25b). -/
theorem frage_anbieter_kuendigt_insolventer_firma :
    let s := Vertragserfuellung.aufloesungGesperrt ⟨2026, 11, 12⟩
    s ⟨2026, 12, 1⟩ .ja .verzugVorEroeffnung .keine = some .ja ∧ s ⟨2026, 12, 1⟩ .ja (.anderer .ja) .keine = some .nein ∧ s ⟨2027, 5, 12⟩ .ja .verzugVorEroeffnung .keine = some .ja ∧ s ⟨2027, 5, 14⟩ .ja .verzugVorEroeffnung .keine = some .nein ∧ Vertragserfuellung.aufloesungGesperrt ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ .ja .verzugVorEroeffnung (.schwereNachteile .ja) = some .nein ∧ Vertragserfuellung.klausel .nein .beiEroeffnung = .ausgeschlossen := by
  decide +kernel

/-- **Frage:** Ich habe die Miete für zwei Jahre vorausbezahlt, bis Ende 2028. Jetzt ist mein Vermieter insolvent. Muss ich noch einmal zahlen?
    **Antwort:** Der Mietvertrag bleibt aufrecht, der Insolvenzverwalter übernimmt ihn (§ 24 Insolvenzordnung). Hat Ihre Wohnung den Kündigungsschutz des Mietrechtsgesetzes, zählt die ganze Vorauszahlung. Ohne diesen Schutz, etwa bei manchen Ferienwohnungen oder Häusern, zählt sie nur bis zu dem Tag, an dem der Vertrag bei sofortiger Kündigung enden würde, im Beispiel bis 30. Juni 2027. Danach zahlen Sie an den Verwalter und melden den Rest als Forderung an.
    Steht die Vorauszahlung im Grundbuch, zählt sie immer ganz. Lassen Sie prüfen, ob für Ihre Wohnung der Kündigungsschutz gilt, etwa bei einer Mietervereinigung. -/
theorem frage_miete_vorausbezahlt :
    let v := fun g k => BestandArbeitsvertrag.vorauszahlungGiltBis g k ⟨2028, 12, 31⟩ ⟨2027, 6, 30⟩
    v false .ja = some ⟨2028, 12, 31⟩ ∧ v false .nein = some ⟨2027, 6, 30⟩ ∧ v true .nein = some ⟨2028, 12, 31⟩ := by
  decide

/-- **Frage:** Mein Arbeitgeber ist seit 12. November 2026 insolvent und schuldet mir den Lohn für September und Oktober. Kann ich sofort gehen?
    **Antwort:** Nicht allein wegen dieses alten Lohns: Ein Austritt nur aus diesem Grund ist nach der Eröffnung unwirksam (§ 25 Abs 3 Insolvenzordnung), und Sie könnten Ansprüche verlieren. Für den offenen Lohn gibt es Insolvenz-Entgelt: Den Antrag stellen Sie bei der IEF-Service GmbH, in der Regel binnen sechs Monaten ab der Eröffnung. Melden Sie den Lohn auch beim Insolvenzgericht als Forderung an.
    Wegen der Insolvenz selbst können Sie nur in bestimmten Lagen austreten, und meist nur einen Monat lang: wenn der Betrieb oder Ihr Bereich geschlossen wird, wenn das Gericht in der Berichtstagsatzung die Fortführung nicht beschließt, wenn Ihr Arbeitgeber in Privatkonkurs ist, oder wenn Sie wegen Einschränkung des Betriebs gekündigt wurden. Gab es keine Berichtstagsatzung und wurde keine Fortführung bekannt gemacht, geht es im vierten Monat. Bleibt neuer Lohn offen und stützen Sie den Austritt darauf, gilt das Verbot nicht, die übrigen Voraussetzungen müssen aber erfüllt sein. Reden Sie vorher mit Arbeiterkammer oder Gewerkschaft. -/
theorem frage_austritt_wegen_altem_lohn :
    let a := BestandArbeitsvertrag.austrittWegenEntgelt ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩
    a true false false = .ausgeschlossen ∧ a true true false = .nichtGeregelt ∧ BestandArbeitsvertrag.austritt ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ true false (.schliessung ⟨2026, 11, 20⟩ .ja) = .besteht ∧ BestandArbeitsvertrag.austritt ⟨2026, 11, 12⟩ ⟨2027, 2, 1⟩ true false (.berichtstagOhneFortfuehrung ⟨2027, 1, 14⟩) = .besteht ∧
    BestandArbeitsvertrag.austritt ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ true false .schuldenregulierung = .besteht ∧ BestandArbeitsvertrag.austritt ⟨2026, 11, 12⟩ ⟨2027, 2, 1⟩ true true (.berichtstagMitFortfuehrung ⟨2027, 1, 14⟩ .ja) = .besteht ∧ BestandArbeitsvertrag.austritt ⟨2026, 11, 12⟩ ⟨2027, 3, 1⟩ true false (.ohneBerichtstag false) = .besteht := by
  decide +kernel

/-- **Frage:** Am 20. November 2026 wurde öffentlich bekannt gemacht, dass der Betrieb meines insolventen Arbeitgebers geschlossen wird. Wie lange kann ich austreten, und was bekomme ich?
    **Antwort:** Bis 21. Dezember 2026, denn der 20. Dezember ist ein Sonntag (§ 25 Abs 1 Insolvenzordnung). In derselben Zeit kann der Insolvenzverwalter mit der Frist aus Gesetz oder Kollektivvertrag kündigen, auch wenn in Ihrem Vertrag eine längere steht; eine zulässig vereinbarte kürzere gilt. Kündigungsbeschränkungen wie Mutterschutz muss er beachten.
    In beiden Fällen steht Ihnen Ersatz bis zu dem Tag zu, an dem eine ordentliche Kündigung gewirkt hätte (§ 25 Abs 2). Das ist nur eine Insolvenzforderung: Melden Sie sie beim Insolvenzgericht an. In Grenzen gibt es dafür Insolvenz-Entgelt; den Antrag stellen Sie in der Regel binnen sechs Monaten ab dem Ende des Arbeitsverhältnisses bei der IEF-Service GmbH. Wird nur ein Teil des Betriebs geschlossen, gilt das nur für die Beschäftigten dort. Lassen Sie sich vor dem Austritt von Arbeiterkammer oder Gewerkschaft beraten, vor allem bei Mutterschutz, Karenz oder als Betriebsrat. -/
theorem frage_austritt_bei_schliessung :
    let a := fun t => BestandArbeitsvertrag.austritt ⟨2026, 11, 12⟩ t true false (.schliessung ⟨2026, 11, 20⟩ .ja)
    a ⟨2026, 12, 21⟩ = .besteht ∧ a ⟨2026, 12, 22⟩ = .nichtGeregelt ∧ BestandArbeitsvertrag.kuendigungsfristTage 60 (some 90) = 60 ∧ BestandArbeitsvertrag.austritt ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ true false (.schliessung ⟨2026, 11, 20⟩ .nein) = .nichtGeregelt := by
  decide +kernel

/-- **Frage:** Ein Kunde hat mir im August 2026 nach drei Mahnungen eine alte Rechnung über 8.000 Euro bezahlt. Im November wurde er insolvent. Der Insolvenzverwalter will das Geld zurück. Darf er das?
    **Antwort:** Ja, wenn der Kunde im August schon zahlungsunfähig war und Sie das wussten oder hätten erkennen müssen (§ 31 Insolvenzordnung). Anzeichen dafür sind nach der Rechtsprechung vergebliche Mahnungen, mehrere oder erfolglose Exekutionen, unbezahlte Urteile und dass er nur noch das Dringendste zahlt. Ob drei Mahnungen genügen, hängt vom Einzelfall ab. Betroffen sind Zahlungen der letzten sechs Monate vor der Eröffnung. Wer Ware gleich bei der Übergabe bezahlt bekam, muss danach nichts zurückgeben.
    Auch ohne diese Kenntnis ist eine Rückforderung möglich, etwa wenn die Rechnung noch gar nicht fällig war oder der Kunde Sie erkennbar bevorzugen wollte (§ 30). Das gilt nur für Zahlungen ab 60 Tage vor der Zahlungsunfähigkeit oder dem Insolvenzantrag, und höchstens ein Jahr vor der Eröffnung zurück. Zahlen Sie nicht vorschnell, lassen Sie die Forderung prüfen. -/
theorem frage_kunde_insolvent_zahlung_zurueck :
    let z := AnfechtungKrise.nachKriseneintritt ⟨2026, 11, 12⟩ ⟨2026, 8, 14⟩ (.am ⟨2026, 7, 1⟩) (some ⟨2026, 10, 20⟩)
    AnfechtungKrise.krisenhandlung z .nein .deckung .mussteBekanntSein .nein = .ja ∧ AnfechtungKrise.krisenhandlung z .nein .deckung .weder .nein = .nein ∧ AnfechtungKrise.krisenhandlung (AnfechtungKrise.nachKriseneintritt ⟨2026, 11, 12⟩ ⟨2026, 4, 14⟩ (.am ⟨2026, 3, 1⟩) none) .nein .deckung .bekannt .nein = .nein ∧
    Anfechtungsgruende.beguenstigung (Anfechtungsgruende.inSechzigTagenOderDanach ⟨2026, 11, 12⟩ ⟨2026, 8, 14⟩ (.am ⟨2026, 7, 1⟩) none) ⟨.ja, .ja, false, .nein, .nein, .weder⟩ = .ja := by
  decide +kernel

/-- **Frage:** Mein Bruder hat mir im Juni 2025 20.000 Euro geschenkt. Im November 2026 ging er in Privatkonkurs. Muss ich das Geld zurückgeben?
    **Antwort:** Damit müssen Sie rechnen. Geschenke aus den letzten zwei Jahren vor der Eröffnung können zurückgefordert werden, auch wenn niemand Böses wollte (§ 29 Insolvenzordnung). Ausgenommen sind übliche Gelegenheitsgeschenke, die Erfüllung einer gesetzlichen Pflicht wie Unterhalt und angemessene Beträge für gemeinnützige Zwecke oder aus sittlicher Pflicht oder Anstand.
    Wussten Sie nicht und mussten Sie nicht wissen, dass er zahlungsunfähig war, ein Insolvenzantrag lief oder er Gläubiger benachteiligen oder bevorzugen wollte, geben Sie nur zurück, was davon noch da ist oder was Sie sich dadurch erspart oder angeschafft haben (§ 39 Abs 3). Das müssen Sie beweisen. Verwaltet Ihr Bruder sein Vermögen im Privatkonkurs selbst, kann jeder seiner Gläubiger das Geschenk anfechten, sonst der Insolvenzverwalter. Ihrem Bruder hilft die staatlich anerkannte Schuldenberatung kostenlos. -/
theorem frage_geschenk_vom_bruder :
    Anfechtungsgruende.schenkung ⟨2026, 11, 12⟩ ⟨2025, 6, 10⟩ .keines .ja 2000000 .keine = .ja ∧ Anfechtungsgruende.schenkung ⟨2026, 11, 12⟩ ⟨2024, 6, 10⟩ .keines .ja 2000000 .keine = .nein ∧ Anfechtungsgruende.schenkung ⟨2026, 11, 12⟩ ⟨2025, 6, 10⟩ .keines .ja 20000 (.gelegenheitsgeschenk 20000) = .nein ∧
    Anfechtungsanspruch.leistung .nein .ja true .nein 2000000 700000 = .bereicherung 700000 ∧ Anfechtungsanspruch.leistung .nein .ja false .nein 2000000 700000 = .ersatz 2000000 ∧ Anfechtungsanspruch.darfAnfechten .nachfolger false .glaeubigeranfechtung .glaeubiger = .besteht := by
  decide

/-- **Frage:** Mein Lieferkunde ist seit 11. November 2026 insolvent. Wie lange kann mich der Insolvenzverwalter wegen alter Zahlungen klagen?
    **Antwort:** In der Regel ein Jahr, also bis 11. November 2027 (§ 43 Insolvenzordnung). Ob eine Klage am 12. November 2027 noch rechtzeitig wäre, ist nicht ganz klar, weil die Eröffnung erst am Tag nach der Bekanntmachung wirkt. Die Frist kann länger dauern: wenn Sie mit dem Verwalter einmal eine Verlängerung um höchstens drei Monate vereinbaren, wenn ein angenommener Sanierungsplan vom Gericht nicht bestätigt wird, oder bei Vergleichsgesprächen. Gab es solche Gespräche, ist auch nach dem Jahr offen, ob die Klage zu spät kommt; heben Sie die Schreiben dazu auf.
    Auch danach kann sich der Verwalter noch auf die Anfechtung berufen, wenn Sie selbst etwas von der Masse verlangen. Eine Verlängerung müssen Sie nicht unterschreiben. -/
theorem frage_frist_anfechtungsklage :
    let r := fun t v => Anfechtungsanspruch.rechtzeitig ⟨2026, 11, 11⟩ t .keiner v .nein
    Anfechtungsanspruch.rechtzeitig ⟨2026, 11, 11⟩ ⟨2027, 11, 15⟩ .keiner .keine .ja .klage = .offen ∧ Anfechtungsanspruch.rechtzeitig ⟨2026, 11, 11⟩ ⟨2027, 11, 15⟩ .keiner .keine .offen .klage = .offen ∧
       r ⟨2027, 11, 11⟩ .keine .klage = .ja ∧ r ⟨2027, 11, 12⟩ .keine .klage = .offen ∧ r ⟨2027, 11, 15⟩ .keine .klage = .nein ∧ r ⟨2028, 2, 11⟩ (.vereinbart 3 true) .klage = .ja ∧ r ⟨2028, 6, 1⟩ .keine .einrede = .ja := by
  decide +kernel

/-- **Frage:** Ich habe dem Insolvenzverwalter 8.000 Euro zurückgezahlt, die mir mein Kunde vor der Insolvenz für eine Rechnung überwiesen hatte. Ist das Geld verloren?
    **Antwort:** Nicht ganz. Ihre Rechnung gilt wieder als offen, Sie können sie als Insolvenzforderung anmelden und bekommen die Quote (§ 41 Abs 2 Insolvenzordnung). Bei 20 Prozent Quote wären das 1.600 Euro. Hat jemand für die Rechnung gebürgt, haftet er in der Regel wieder.
    Sie dürfen nicht einfach weniger zurückzahlen, weil Sie noch etwas zu bekommen haben: Aufrechnen ist verboten (§ 42). -/
theorem frage_forderung_lebt_auf :
    Anfechtungsanspruch.gegenleistung 800000 0 = (0, 800000) ∧ Anfechtungsanspruch.aufrechenbar .anSchuldner = .ausgeschlossen := by
  decide

end AustrianLawLean.Fragen.InsolvenzVertraegeAnfechtung
