import AustrianLawLean.IO.Bekanntmachung
import AustrianLawLean.IO.Entlohnung
import AustrianLawLean.IO.Glaeubigerausschuss
import AustrianLawLean.IO.KostenvorschussOrgane
import AustrianLawLean.IO.Sicherung
import AustrianLawLean.IO.Verwalterbestellung
import AustrianLawLean.IO.Verwalterpflichten

/-!
# Fragen: Insolvenzverwalter, Kosten und Bekanntmachung

Beispielfragen zu §§ 72a bis 88 IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzVerwalterKosten

open _root_.AustrianLawLean.IO

/-- **Frage:** Ich bin Mitte Jänner 2027 als Geschäftsführer einer GmbH zurückgetreten. Zwei Wochen später kam der Insolvenzantrag, jetzt verlangt das Gericht 4.000 Euro von mir. Muss ich zahlen?
    **Antwort:** Ja. Wer in den letzten drei Monaten vor dem Antrag Geschäftsführer war, muss für die ersten Kosten des Verfahrens aufkommen, bis höchstens 4.000 Euro (§ 72a Insolvenzordnung). Mehrere Geschäftsführer schulden den Betrag gemeinsam: Zahlt eine Person alles, sind die anderen gegenüber dem Gericht frei.
    Sie haben 14 Tage ab der Zustellung Zeit. Wenn Sie nicht zahlen, müssen Sie dem Gericht in dieser Frist ein Verzeichnis Ihres Vermögens vorlegen; der Betrag bleibt trotzdem offen und kann bei Ihnen gepfändet werden. Ein Rekurs hilft nur, wenn Sie bestreiten, dass Sie überhaupt zahlen müssen, etwa weil Sie schon früher ausgeschieden sind, und er schiebt die Zahlung nicht auf. Was Sie zahlen, bekommen Sie nur aus der Insolvenzmasse zurück, wenn dort genug Geld ist. -/
theorem frage_vorschuss_nach_ruecktritt :
    let v := fun bis => KostenvorschussOrgane.verpflichtet ⟨2027, 1, 30⟩ .juristischePerson (.organ ⟨2020, 1, 1⟩ (some bis))
    v ⟨2027, 1, 15⟩ = .besteht ∧ v ⟨2026, 10, 29⟩ = .nichtGeregelt ∧ KostenvorschussOrgane.nochZuZahlen 600000 [400000] = 0 ∧ KostenvorschussOrgane.auftrag ⟨2027, 2, 4⟩ ⟨2027, 2, 18⟩ 400000 false = .fristLaeuft ∧ KostenvorschussOrgane.auftrag ⟨2027, 2, 4⟩ ⟨2027, 2, 19⟩ 400000 true = .nurVerzeichnis ∧
    KostenvorschussOrgane.rekursZulaessig .keineStellung = .besteht ∧ KostenvorschussOrgane.rekursZulaessig .keinGeld = .ausgeschlossen ∧ KostenvorschussOrgane.zahlenTrotzRekurs false = .besteht ∧ KostenvorschussOrgane.rueckforderung .vorschussAlsMasseforderung = .besteht := by
  decide +kernel

/-- **Frage:** Seit mein Geschäft im Konkurs ist, bekommt der Insolvenzverwalter meine Briefe. Darf er das, auch bei privater Post?
    **Antwort:** Ja, solange die Postsperre gilt. Der Verwalter darf die Post öffnen. Private Briefe, die mit der Masse nichts zu tun haben, muss er Ihnen aber unverzüglich geben; was die Masse betrifft, behält er, und Sie dürfen es einsehen (§ 78 Insolvenzordnung). Fragen Sie bei ihm nach, wenn etwas fehlt, und beschweren Sie sich notfalls beim Insolvenzgericht.
    Im Privatkonkurs mit Eigenverwaltung und im Sanierungsverfahren mit Eigenverwaltung kommt die Post weiter zu Ihnen. -/
theorem frage_post_im_konkurs :
    Sicherung.postAn .verwalter false false = .verwalter ∧ Sicherung.nachOeffnung false false = .demSchuldnerAusfolgen ∧ Sicherung.nachOeffnung false true = .behaltenMitEinsicht ∧ Sicherung.postAn .eigenverwaltung false false = .schuldner ∧ Verwalterpflichten.beschwerde .schuldner = .besteht := by
  decide

/-- **Frage:** Über mein Unternehmen wurde auf Antrag eines Gläubigers der Konkurs eröffnet. Im Internet steht es seit 1. März 2027, der Brief kam erst am 10. März. Wie lange kann ich mich wehren?
    **Antwort:** Bis 15. März 2027. Die 14 Tage für den Rekurs laufen ab der Bekanntmachung in der Ediktsdatei, nicht ab dem Brief (§§ 257, 260 Insolvenzordnung). Warten Sie also nicht auf die Post, und holen Sie sofort Rat bei einer Anwältin oder einem Anwalt.
    Das Verfahren läuft trotz des Rekurses weiter. Erst wenn der Antrag rechtskräftig abgewiesen ist, wird das bekannt gemacht, und die Einträge werden gelöscht (§ 79). -/
theorem frage_rekurs_gegen_konkurs :
    let r := Bekanntmachung.rekursRechtzeitig true (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 10⟩)
    r ⟨2027, 3, 15⟩ = true ∧ r ⟨2027, 3, 16⟩ = false ∧ Bekanntmachung.wirkungenBeenden (.abgewiesen false) = .nichtGeregelt ∧ Bekanntmachung.wirkungenBeenden (.abgewiesen true) = .besteht := by
  decide +kernel

/-- **Frage:** Der Konkurs meiner Firma wurde am 10. März 2022 aufgehoben. Im Firmenbuch steht er immer noch. Geht das weg?
    **Antwort:** Ja, aber nur auf Ihren Antrag. Fünf Jahre nach der Aufhebung, hier ab 11. März 2027, können Sie die Löschung verlangen (§ 77a Insolvenzordnung).
    Gab es einen Sanierungsplan und haben Sie ihn vollständig erfüllt, geht es früher: Beantragen Sie zuerst beim Insolvenzgericht, dass die Insolvenzdatei nicht mehr eingesehen werden kann, und legen Sie die Zahlungsbelege bei (§ 256). Mit diesem Beschluss können Sie die Löschung im Firmenbuch gleich beantragen. -/
theorem frage_firmenbuch_loeschen :
    let v : Bekanntmachung.Verlauf := ⟨some ⟨2022, 3, 10⟩, false, false, none, none⟩
    Bekanntmachung.loeschen .eroeffnung v true ⟨2027, 3, 11⟩ = .besteht ∧ Bekanntmachung.loeschen .eroeffnung v true ⟨2027, 3, 10⟩ = .nichtGeregelt ∧ Bekanntmachung.loeschen .eroeffnung v false ⟨2027, 3, 11⟩ = .nichtGeregelt ∧
    Bekanntmachung.loeschen .eroeffnung { v with einsichtAusgeschlossenAufAntragVom := some ⟨2024, 5, 2⟩ } true ⟨2024, 7, 1⟩ = .besteht := by
  decide

/-- **Frage:** Der Insolvenzverwalter hat früher den Schuldner als Anwalt vertreten. Kann ich als Gläubigerin verlangen, dass er abgelöst wird?
    **Antwort:** Nein, allein können Sie die Ablöse nicht beantragen. Das können der Schuldner, jedes Mitglied des Gläubigerausschusses und die Gläubigerversammlung; das Gericht kann den Verwalter auch von sich aus entheben (§ 87 Insolvenzordnung). Schreiben Sie dem Gericht, was Sie wissen, und bringen Sie es in der Gläubigerversammlung vor.
    Ihr Hinweis hat Gewicht: Ein Verwalter muss unabhängig sein, und wer den Schuldner in den letzten fünf Jahren vertreten hat, muss das dem Gericht melden und ist in der Regel ungeeignet (§ 80b). Gegen die Bestellung selbst können Sie binnen 14 Tagen ab der Bekanntmachung Rekurs erheben, wenn Sie Ihre Forderung bescheinigen können, etwa mit Rechnung und Lieferschein. -/
theorem frage_verwalter_befangen :
    Verwalterbestellung.enthebungsantrag .einzelnerGlaeubiger = .ausgeschlossen ∧ Verwalterbestellung.enthebungsantrag .schuldner = .besteht ∧ Verwalterbestellung.enthebungsantrag .ausschussmitglied = .besteht ∧ Verwalterbestellung.enthebungsantrag (.glaeubigerversammlung true false) = .besteht ∧ Verwalterbestellung.unabhaengig [.vertrittSchuldner] = .offen ∧
    Verwalterbestellung.anzeigen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .verwalter .schuldnerseite (some ⟨2024, 6, 30⟩) .nein = .besteht ∧ Verwalterbestellung.rekurs .bestellung .einzelnerGlaeubiger = .besteht := by
  decide

/-- **Frage:** Der Verwalter hat die Maschinen der insolventen Firma um 50.000 Euro zu billig verkauft. Kann ich ihn als Gläubiger verklagen?
    **Antwort:** Erst wenn das Insolvenzverfahren aufgehoben ist, und nur auf Ihren Anteil. Bestellt das Gericht danach noch einmal einen Verwalter, um weiteres Geld zu verteilen, klagt wieder nur dieser. So ein Fehler trifft alle Gläubiger; solange das Verfahren läuft, kann den Schaden nur ein neuer Verwalter für die Masse einklagen (§ 81 Insolvenzordnung). Bei 8.000 Euro von insgesamt 200.000 Euro Forderungen geht es für Sie um 2.000 Euro. Sie müssen zeigen, dass der Verwalter eine Pflicht verletzt hat und Ihnen dadurch ein Schaden entstanden ist. Dass er sorgfältig genug gearbeitet hat, muss er selbst beweisen.
    Beschweren Sie sich jetzt schon schriftlich beim Insolvenzgericht (§ 84); gegen dessen Antwort gibt es für Sie kein Rechtsmittel. Trifft der Fehler nur Sie, etwa bei Ihrem Pfand, können Sie den Schaden selbst einklagen. -/
theorem frage_verwalter_verkauft_zu_billig :
    Verwalterpflichten.haftung .ja .ja .ja .glaeubiger = .besteht ∧ Verwalterpflichten.klagelegitimation .gemeinschaft .laufend .geschaedigter = .ausgeschlossen ∧ Verwalterpflichten.klagelegitimation .gemeinschaft (.aufgehoben false) .geschaedigter = .besteht ∧ Verwalterpflichten.klagelegitimation .gemeinschaft (.aufgehoben true) .geschaedigter = .ausgeschlossen ∧ Verwalterpflichten.beweislast .sorgfalt = .verwalter ∧ Verwalterpflichten.beweislast .schaden = .geschaedigter ∧ Verwalterpflichten.klagelegitimation .einzel .laufend .geschaedigter = .besteht ∧
    Verwalterpflichten.schadensanteil 5000000 800000 20000000 = some 200000 ∧ Verwalterpflichten.beschwerde .glaeubiger = .besteht ∧ Verwalterpflichten.rekurs .beschwerdeentscheidung .glaeubiger = .ausgeschlossen := by
  decide

/-- **Frage:** Muss ich im Privatkonkurs einen Insolvenzverwalter bezahlen?
    **Antwort:** Meist nicht. Im Privatkonkurs verwalten Sie Ihr Vermögen in der Regel selbst, dann gibt es keinen Verwalter (§§ 186, 190 Insolvenzordnung). Wird doch einer bestellt, hängt sein Lohn davon ab, wie viel er einbringt. Bei 20.000 Euro sind es in der Regel 4.000 bis 7.000 Euro, dazu Umsatzsteuer und Auslagen (§§ 82, 191). Die Spanne kommt daher, dass die Gerichte noch nicht geklärt haben, ob der feste Betrag von 3.000 Euro, der bei Firmen gilt, auch im Privatkonkurs dazukommt.
    Ist fast nichts da, sind es deshalb wenigstens 1.000 oder 3.000 Euro. Das Geld kommt aus der Masse und wird vor den Gläubigern bezahlt. Die staatlich anerkannte Schuldenberatung hilft kostenlos beim Antrag und bei der Frage, ob Sie selbst verwalten können. -/
theorem frage_kosten_verwalter_privatkonkurs :
    Verwalterbestellung.verwalterBestellen (.schuldenregulierung true false false) = .ausgeschlossen ∧ Verwalterbestellung.verwalterBestellen (.schuldenregulierung false false false) = .besteht ∧ Entlohnung.imPrivatkonkurs ⟨2027, 6, 1⟩ 2000000 = (400000, 700000) ∧ Entlohnung.imPrivatkonkurs ⟨2027, 6, 1⟩ 0 = (100000, 300000) := by
  decide

/-- **Frage:** Unsere Firma ist insolvent und soll verkauft werden. Haben wir als Beschäftigte etwas mitzureden?
    **Antwort:** Ja. Beim Verkauf des ganzen Unternehmens muss das Gericht immer einen Gläubigerausschuss bestellen, auch bei einem kleinen Betrieb. Er hat drei bis sieben Mitglieder, eines davon vertritt die Arbeitnehmer (§ 88 Insolvenzordnung). Betriebsrat und Arbeiterkammer kann das Gericht nicht übergehen, wenn die Zeit für eine Anhörung reicht; sie können auch jemanden vorschlagen. Der Verkauf braucht die Genehmigung des Ausschusses und des Gerichts (§ 117).
    Ein Recht auf einen bestimmten Sitz gibt es nicht. Offenen Lohn beantragen Sie als Insolvenz-Entgelt bei der IEF-Service GmbH, binnen sechs Monaten ab der Eröffnung; endet Ihr Arbeitsverhältnis erst später, beginnen die sechs Monate mit dem Ende neu (§ 6 IESG). Arbeiterkammer und Gewerkschaft helfen dabei. -/
theorem frage_beschaeftigte_beim_verkauf :
    Glaeubigerausschuss.beizuordnen .nein .unternehmen = .besteht ∧ Glaeubigerausschuss.beizuordnen .nein .keines = .nichtGeregelt ∧ Glaeubigerausschuss.zusammensetzungRichtig [.fuerArbeitnehmer, .glaeubiger, .glaeubiger] = true ∧ Glaeubigerausschuss.zusammensetzungRichtig [.glaeubiger, .glaeubiger, .glaeubiger] = false ∧
    (Verwalterpflichten.wirkung ⟨.unternehmen, some false, true, none, .nein, false⟩).nachAussen = .ausgeschlossen := by
  decide

end AustrianLawLean.Fragen.InsolvenzVerwalterKosten
