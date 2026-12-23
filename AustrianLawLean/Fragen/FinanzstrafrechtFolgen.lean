import AustrianLawLean.FinStrG.Haftung
import AustrianLawLean.FinStrG.Strafarten
import AustrianLawLean.FinStrG.Verfall
import AustrianLawLean.FinStrG.Verfallsdrohung
import AustrianLawLean.FinStrG.Verkuerzungszuschlag
import AustrianLawLean.FinStrG.Vollstreckungsverjaehrung
import AustrianLawLean.FinStrG.Zusammentreffen

/-!
# Fragen: Finanzstrafrecht, Strafen und ihre Folgen

Beispielfragen zu §§ 15 bis 32 FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtFolgen

open FinStrG

/-- **Frage:** Bei einer Betriebsprüfung sind 20 000 Euro Steuer für 2023 offen geblieben, und die Prüferin vermutet ein Finanzvergehen. Kann ich ein Strafverfahren abwenden, indem ich mehr zahle?
    **Antwort:** Ja, das geht oft mit dem Verkürzungszuschlag (§ 30a Finanzstrafgesetz): 10 % mehr, hier 2 000 Euro. Seit 2026 darf die Nachforderung höchstens 33 000 Euro für ein Jahr und 100 000 Euro insgesamt betragen; über 50 000 Euro sind es
    15 %. Sie müssen spätestens 14 Tage nach der Festsetzung der Nachforderung zustimmen, auf ein Rechtsmittel gegen den Zuschlag verzichten und binnen eines Monats zahlen; für die Nachforderung selbst (nicht für den Zuschlag) sind mit bewilligter Zahlungserleichterung bis zu sechs Monate möglich. Das geht nicht, wenn schon ein Finanzstrafverfahren läuft, wenn Sie
    Selbstanzeige erstattet haben, bei Zöllen, oder wenn eine Strafe nötig ist, um Sie von weiteren Taten abzuhalten. Den Zuschlag setzt das Finanzamt fest; es darf das, muss aber nicht. -/
theorem frage_verkuerzungszuschlag :
    Verkuerzungszuschlag.festsetzbar ⟨2026, 3, 20⟩ Verkuerzungszuschlag.musterAntrag = .ja ∧ Verkuerzungszuschlag.zuschlagCent ⟨2026, 3, 20⟩ Verkuerzungszuschlag.musterAntrag.nachforderungen = 200000 ∧
    Verkuerzungszuschlag.festsetzbar ⟨2026, 3, 20⟩ { Verkuerzungszuschlag.musterAntrag with strafverfahrenAnhaengig := true } = .nein ∧
    Verkuerzungszuschlag.straffrei Verkuerzungszuschlag.musterAntrag ⟨2026, 3, 20⟩ none (some ⟨2026, 4, 2⟩) (some ⟨2026, 4, 20⟩) = .ja := by
  decide +kernel

/-- **Frage:** Mein Angestellter hat bei der Arbeit Abgaben hinterzogen und kann seine Geldstrafe nicht zahlen. Muss ich sie als Arbeitgeber zahlen?
    **Antwort:** Nur, wenn Sie selbst ein Verschulden trifft (§ 28 Finanzstrafgesetz): Sie haben ihn auffallend sorglos ausgewählt oder beaufsichtigt, oder Sie wussten von der Tat (oder wussten es nur aus auffallender Sorglosigkeit nicht) und hätten sie
    verhindern können. Außerdem muss er die Tat im Rahmen seiner dienstlichen Aufgaben begangen haben, und bei ihm selbst darf nichts zu holen sein. Ist gegen Ihr Unternehmen eine Verbandsgeldbuße zu verhängen, haften Sie daneben nicht. Zeigen Sie
    die Tat so früh an, dass auch eine Selbstanzeige noch gewirkt hätte, haften Sie ebenfalls nicht (§ 30 Abs 2). -/
theorem frage_finanzstrafe_des_angestellten :
    Haftung.haftet .ja Haftung.musterSorgfaeltig .nein = .nein ∧ Haftung.haftet .ja { Haftung.musterSorgfaeltig with auswahlAufsicht := .ja } .nein = .ja ∧ Haftung.haftet .ja { Haftung.musterSorgfaeltig with wusste := true } .ja = .nein ∧
    Haftung.inAnspruchZuNehmen ⟨2026, 3, 2⟩ .ja true false .nein = .ja ∧ Haftung.inAnspruchZuNehmen ⟨2026, 3, 2⟩ .ja false false .nein = .nein ∧ Haftung.inAnspruchZuNehmen ⟨2026, 3, 2⟩ .ja true false .ja = .nein := by
  decide +kernel

/-- **Frage:** Ich habe mein Auto verliehen, und der Freund hat darin versteckte Ware geschmuggelt. Verliere ich das Auto?
    **Antwort:** Hat Ihr Freund allein geschmuggelt und hat das Auto kein eingebautes Versteck: nein. Dann verfällt nur die Ware (§ 35 Abs 4 Finanzstrafgesetz). Hat er als Mitglied einer Bande, mit einer Waffe oder mit gefälschten Papieren als
    Abgabenbetrug geschmuggelt (§§ 38a und 39), kann auch das Auto verfallen. Sie behalten es, wenn Sie Ihr Eigentum nachweisen und Ihnen niemand vorwerfen kann, dass Sie davon wussten oder auffallend sorglos waren (§ 17 Abs 3); Ihr Freund muss
    dann den Wert ersetzen (§ 19). Hat das Auto ein eingebautes Versteck, das sich nicht entfernen lässt, verfällt es auch ohne Ihr Verschulden. -/
theorem frage_verliehenes_auto :
    let auto : Verfall.Lage := { Verfall.musterWare with gegenstand := .befoerderungsmittel, verborgen := .ja, eigentum := .dritterNachgewiesen }
    Verfall.folge ⟨2026, 3, 2⟩ { auto with angedroht := Verfallsdrohung.drohung (.eingangsabgaben false) .schmuggel false .befoerderungsmittel } = .keine ∧ Verfallsdrohung.drohung (.bandeOderGewalt false) .schmuggel false .befoerderungsmittel = true ∧
    Verfall.folge ⟨2026, 3, 2⟩ auto = .wertersatz ∧ Verfall.folge ⟨2026, 3, 2⟩ { auto with vorwurfDritter := .ja } = .verfall ∧ Verfall.folge ⟨2026, 3, 2⟩ { auto with gegenstand := .mitVorrichtung } = .verfall := by
  decide +kernel

/-- **Frage:** Die Finanzstrafbehörde hat gegen mich eine Geldstrafe verhängt, die ich nicht zahlen kann. Muss ich ins Gefängnis?
    **Antwort:** Das ist möglich. Finanzstrafbehörden sind das Amt für Betrugsbekämpfung und das Zollamt Österreich, in schweren Fällen straft das Gericht. Mit der Geldstrafe wird immer auch eine Ersatzfreiheitsstrafe festgesetzt, für den Fall, dass die Geldstrafe nicht eingebracht werden kann (§ 20 Finanzstrafgesetz). Bei der Finanzstrafbehörde sind es höchstens sechs Wochen, bei
    einem Spruchsenat, der wegen der Höhe des Betrags zuständig ist, drei Monate, beim Gericht ein bis zwei Jahre. Beantragen Sie rechtzeitig Zahlungserleichterungen und lassen Sie sich beraten. -/
theorem frage_geldstrafe_nicht_bezahlt :
    Strafarten.ersatzHoechst ⟨2026, 3, 2⟩ .finanzstrafbehoerde 2000000 1000000 = some (.wochen 6) ∧ Strafarten.ersatzHoechst ⟨2026, 3, 2⟩ .spruchsenatWertbetrag 20000000 10000000 = some (.monate 3) ∧
    Strafarten.ersatzHoechst ⟨2026, 3, 2⟩ .gericht 40000000 20000000 = some (.monate 12) ∧ Strafarten.ersatzHoechst ⟨2026, 3, 2⟩ .gericht 120000000 60000000 = some (.monate 24) := by
  decide +kernel

/-- **Frage:** Kann eine Geldstrafe wegen Steuerhinterziehung zur Bewährung ausgesetzt werden?
    **Antwort:** Nur zum Teil und nur vom Gericht, nicht von der Finanzstrafbehörde (§ 26 Finanzstrafgesetz). Höchstens die Hälfte darf bedingt sein, und zu zahlen bleiben immer mindestens 10 % des hinterzogenen Betrags. Beispiel: 200 000 Euro hinterzogen,
    100 000 Euro Geldstrafe: Bis zu 50 000 Euro können bedingt sein. Bei nur 30 000 Euro Geldstrafe sind es höchstens 10 000. Die noch offene Steuer müssen Sie auf Weisung des Gerichts trotzdem zahlen. -/
theorem frage_geldstrafe_bedingt :
    Strafarten.nachsehbar false .geldstrafe = false ∧ Strafarten.nachsehbar true .geldstrafe = true ∧ Strafarten.geldstrafeHoechstensBedingt ⟨2026, 3, 2⟩ 10000000 20000000 = some 5000000 ∧
    Strafarten.geldstrafeHoechstensBedingt ⟨2026, 3, 2⟩ 3000000 20000000 = some 1000000 ∧ Strafarten.weisung true true true 500000 .nein = .sofort 500000 := by
  decide +kernel

/-- **Frage:** Meine Finanzstrafe ist seit 10. März 2021 rechtskräftig, und ich habe nie bezahlt. Kann sie noch eingetrieben werden?
    **Antwort:** Ohne Verlängerung nicht mehr: Die Frist dauert fünf Jahre und ist am 10. März 2026 abgelaufen (§ 32 Finanzstrafgesetz). Sie verlängert sich aber oft: Nicht mitgezählt werden etwa die Probezeit, ein bewilligter Zahlungsaufschub, Zeiten im Ausland oder in Haft und die Dauer eines Verfahrens
    beim Verfassungs- oder Verwaltungsgerichtshof. Wurden Sie in dieser Zeit wieder wegen eines Finanzvergehens bestraft, bleibt die alte Strafe mindestens so lange vollstreckbar wie die neue. Wurde eine Freiheitsstrafe schon teilweise vollzogen, beginnt die Frist für sie danach von neuem. Ist die Geldstrafe verjährt, darf auch die
    Ersatzfreiheitsstrafe nicht mehr vollzogen werden. -/
theorem frage_alte_finanzstrafe :
    let bis (z : Vollstreckungsverjaehrung.Zeiten) := Vollstreckungsverjaehrung.vollstreckbarBis ⟨2026, 3, 2⟩ ⟨2021, 3, 10⟩ .geldstrafeOderWertersatz z none
    bis Vollstreckungsverjaehrung.keineZeiten = some ⟨2026, 3, 10⟩ ∧ Vollstreckungsverjaehrung.vollstreckbar (bis Vollstreckungsverjaehrung.keineZeiten) ⟨2026, 12, 23⟩ = .nein ∧ bis { Vollstreckungsverjaehrung.keineZeiten with aufschub := 31 } = some ⟨2026, 4, 10⟩ ∧
    Vollstreckungsverjaehrung.ersatzfreiheitsstrafeVollstreckbar (some ⟨2026, 3, 10⟩) ⟨2026, 3, 11⟩ true = .nein := by
  decide +kernel

/-- **Frage:** Ich habe für die Steuer eine Rechnung gefälscht. Werde ich auch wegen Urkundenfälschung bestraft?
    **Antwort:** Nein, wenn die Fälschung im Zusammenhang mit dem Finanzvergehen steht: Dann werden Sie nur nach dem Finanzstrafgesetz bestraft (§ 22 Abs 3). Haben Sie mit der Rechnung auch jemand anderen getäuscht, etwa eine Bank, kann für diese Tat
    der Zusammenhang fehlen; das ist im Einzelfall zu beurteilen. Fehlt er, kommen die Strafen zusammen, ebenso bei anderen Straftaten, die § 22 nicht nennt, etwa Bestechung. -/
theorem frage_gefaelschte_rechnung :
    Zusammentreffen.nurFinanzvergehen ⟨2026, 3, 2⟩ .p223 .ja true = .ja ∧ Zusammentreffen.nurFinanzvergehen ⟨2026, 3, 2⟩ .p223 .nein true = .nein ∧ Zusammentreffen.nurFinanzvergehen ⟨2026, 3, 2⟩ .andere .ja true = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.FinanzstrafrechtFolgen
