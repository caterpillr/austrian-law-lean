import AustrianLawLean.IO.AbschoepfungGlaeubiger
import AustrianLawLean.IO.InsolvenzInternational
import AustrianLawLean.IO.Restschuldbefreiung

/-!
# Fragen zu Abschöpfungsverfahren, Restschuldbefreiung und Insolvenz im Ausland

§§ 199 bis 220i IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzAbschoepfung

open _root_.AustrianLawLean.IO

/-- **Frage:** Die Gläubiger haben meinen Zahlungsplan abgelehnt. Kann ich meine Schulden trotzdem loswerden?
    **Antwort:** Ja, mit dem Abschöpfungsverfahren; dafür brauchen Sie keine Zustimmung der Gläubiger (§§ 199 bis 202 Insolvenzordnung). Beantragen müssen Sie es spätestens mit dem Zahlungsplan. Als Verbraucher treten Sie fünf Jahre lang den pfändbaren Teil Ihres Einkommens ab. Ein Gläubiger kann es verhindern, wenn er etwa glaubhaft macht, dass Sie Vermögen verschwiegen haben. Die Schuldenberatung hilft kostenlos beim Antrag. -/
theorem frage_plan_abgelehnt :
    (Abschoepfung.Stand.gescheitert .ja .ja).schritt = .entscheiden ∧ Abschoepfung.entscheide true Abschoepfung.tage .abschoepfungsplan [] .ja = some .eingeleitet ∧ Abschoepfung.laufzeiten true Abschoepfung.tage.antrag = [5] ∧ Abschoepfung.entscheide true Abschoepfung.tage .abschoepfungsplan [⟨.pflichten .ja .ja, true, .ja⟩] .ja = some .abgewiesen := by
  decide

/-- **Frage:** Ich hatte vor fünfzehn Jahren schon ein Abschöpfungsverfahren und wurde damals schuldenfrei. Kann ich noch eines machen?
    **Antwort:** Nein, wenn ein Gläubiger sich darauf beruft: Vom Beginn des alten Abschöpfungsverfahrens bis zum neuen Antrag müssen 20 Jahre vergehen (§ 201 Insolvenzordnung). Das gilt auch, wenn das alte vorzeitig eingestellt wurde, nicht aber, wenn es nur an der damaligen Mindestquote scheiterte. Beruft sich kein Gläubiger darauf, wird das neue Verfahren trotzdem eingeleitet. Ein Zahlungsplan ist schon nach zehn Jahren wieder möglich, dafür brauchen Sie aber die Mehrheit der Gläubiger. Lassen Sie sich vorher bei der Schuldenberatung beraten. -/
theorem frage_abschoepfung_zweites_mal :
    let d := Abschoepfung.entscheide true Abschoepfung.tage .abschoepfungsplan
    d [⟨.frueher ⟨2012, 3, 1⟩ .restschuldbefreiung, true, .ja⟩] .ja = some .abgewiesen ∧ d [⟨.frueher ⟨2012, 3, 1⟩ .restschuldbefreiung, false, .ja⟩] .ja = some .eingeleitet ∧ d [⟨.frueher ⟨2012, 3, 1⟩ .eingestellt, true, .ja⟩] .ja = some .abgewiesen ∧ d [⟨.frueher ⟨2007, 3, 1⟩ .restschuldbefreiung, true, .ja⟩] .ja = some .eingeleitet ∧ d [⟨.frueher ⟨2012, 3, 1⟩ .ohneBefreiung, true, .ja⟩] .ja = some .eingeleitet ∧ Schuldenregulierung.inZehnJahren (some (⟨2012, 3, 1⟩, .restschuldbefreiung)) ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein := by
  decide

/-- **Frage:** Ich bin im Abschöpfungsverfahren und erbe 10.000 Euro. Darf ich das Geld behalten?
    **Antwort:** Nein. Erbschaften, Geschenke und Gewinne im Glücksspiel müssen Sie dem Treuhänder geben (§ 210 Insolvenzordnung); melden Sie die Erbschaft sofort, nicht erst, wenn das Verlassenschaftsverfahren fertig ist. Behalten Sie das Geld schuldhaft und bekommen die Gläubiger dadurch weniger, kann einer von ihnen bis zum Ende der Laufzeit die Einstellung beantragen, binnen eines Jahres, seit er davon weiß; dann werden Sie nicht schuldenfrei. Auch danach droht etwas: Haben Sie viel Geld vorsätzlich verschwiegen, kann das Gericht die Befreiung noch widerrufen, wenn es ein Gläubiger binnen zwei Jahren beantragt. Erspartes aus dem unpfändbaren Einkommen steht nicht auf der Liste dessen, was Sie abgeben müssen. -/
theorem frage_erbschaft :
    (AbschoepfungObliegenheiten.Verstoss.behalten .vonTodesWegen).verletzt = .ja ∧ (AbschoepfungObliegenheiten.Verstoss.behalten .geschenk).verletzt = .ja ∧ (AbschoepfungObliegenheiten.Verstoss.behalten .anderes).verletzt = .nein ∧ AbschoepfungObliegenheiten.beispiel.erfolgreich ⟨2032, 1, 1⟩ = .ja ∧ AbschoepfungObliegenheiten.beispiel.erfolgreich ⟨2028, 5, 31⟩ = .nein ∧ Restschuldbefreiung.widerruf.erfolgreich .abschoepfungsplan ⟨2032, 4, 1⟩ = .ja ∧ ({ AbschoepfungObliegenheiten.beispiel with tag := ⟨2029, 3, 5⟩ }).erfolgreich ⟨2032, 1, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ich habe im Abschöpfungsverfahren meine Arbeit verloren. Ist jetzt alles umsonst?
    **Antwort:** Nein. Sie müssen sich aber um Arbeit bemühen und dürfen keine zumutbare Stelle ablehnen (§ 210 Insolvenzordnung). Heben Sie Bewerbungen auf und antworten Sie dem Treuhänder immer. Lädt Sie das Gericht, gehen Sie hin: Wer trotz Hinweis unentschuldigt fehlt, verliert das Verfahren, auch wenn er sonst alles richtig gemacht hat. Auch ohne Einkommen läuft die Zeit weiter; wenn Sie alle Pflichten erfüllen, auch die Berichte an das Gericht, sind Sie am Ende schuldenfrei, nur einzelne Schulden bleiben, etwa Geldstrafen. -/
theorem frage_arbeit_verloren :
    (AbschoepfungObliegenheiten.Verstoss.arbeit (.ohne .ja .nein)).verletzt = .nein ∧ (AbschoepfungObliegenheiten.Verstoss.arbeit (.ohne .ja .ja)).verletzt = .ja ∧ (AbschoepfungObliegenheiten.Verstoss.arbeit (.ohne .nein .nein)).verletzt = .ja ∧ AbschoepfungObliegenheiten.einstellen ⟨2032, 3, 1⟩ (.mitteilung ⟨2028, 6, 1⟩ ⟨true, false, .nein, false⟩) = .ja ∧ AbschoepfungObliegenheiten.einstellen ⟨2032, 3, 1⟩ (.mitteilung ⟨2028, 6, 1⟩ ⟨true, false, .ja, false⟩) = .nein ∧ ({ Restschuldbefreiung.beispiel with angemeldet := [(4000000, 0)] }).ergebnis ⟨2032, 3, 2⟩ = some .befreit := by
  decide +kernel

/-- **Frage:** Darf ich im Abschöpfungsverfahren etwas auf Raten kaufen?
    **Antwort:** Ja, aber nur, wenn Sie die Raten sicher zahlen können. Neue Schulden, die Sie bei Fälligkeit nicht zahlen können, sind verboten (§ 210 Insolvenzordnung). Dann genügt der Antrag eines alten Gläubigers, und das Gericht stellt das Verfahren ein, auch wenn ihm dadurch gar kein Schaden entstanden ist. Zahlen Sie auch keinem alten Gläubiger heimlich etwas extra. -/
theorem frage_ratenkauf :
    (AbschoepfungObliegenheiten.Verstoss.neueSchulden true .ja).verletzt = .nein ∧ (AbschoepfungObliegenheiten.Verstoss.neueSchulden true .nein).verletzt = .ja ∧ (AbschoepfungObliegenheiten.Grund.verstoss (.neueSchulden true .nein) .nein .ja false).reicht = .ja ∧ (AbschoepfungObliegenheiten.Verstoss.vorteil).verletzt = .ja := by
  decide

/-- **Frage:** Die fünf Jahre sind bald um, aber meine Gläubiger haben fast nichts bekommen. Werde ich trotzdem schuldenfrei?
    **Antwort:** Ja. Eine Mindestquote gibt es nicht mehr (§ 213 Insolvenzordnung, für Anträge seit November 2017). Das Gericht spricht die Befreiung nach Ablauf der Zeit von selbst aus. Nur wenn bis dahin ein Gläubiger die Einstellung beantragt hat, wartet es, bis darüber entschieden ist. Haben Sie den Antrag nach dem 16. Juli 2021 gestellt, endet das Verfahren schon früher, sobald alle angemeldeten Forderungen bezahlt sind. -/
theorem frage_fuenf_jahre_um :
    Restschuldbefreiung.beispiel.ergebnis ⟨2032, 3, 1⟩ = some .laeuft ∧ Restschuldbefreiung.beispiel.ergebnis ⟨2032, 3, 2⟩ = some .befreit ∧ ({ Restschuldbefreiung.beispiel with einstellung := .offen ⟨2032, 2, 20⟩ }).ergebnis ⟨2032, 3, 2⟩ = some .ausgesetzt ∧ ({ Restschuldbefreiung.beispiel with angemeldet := [(100, 100)] }).ergebnis ⟨2029, 1, 1⟩ = some .befreit := by
  decide

/-- **Frage:** Sind nach dem Abschöpfungsverfahren wirklich alle Schulden weg, auch Strafen und Schmerzengeld?
    **Antwort:** Nein, nicht alle. Geldstrafen bleiben, ebenso Schulden aus einer vorsätzlichen unerlaubten Handlung, etwa Schmerzengeld nach einer Schlägerei oder ein Schaden durch Betrug (§§ 58, 215 Insolvenzordnung). Auch Unterhalt bleibt, wenn Sie ihn vorsätzlich und strafbar nicht gezahlt haben. Nicht erfasst sind auch Gläubiger, die Sie verschwiegen haben und die vom Verfahren nichts wussten, und neue Schulden aus der Zeit nach der Eröffnung. Kredite, alte Mieten und Rechnungen sind weg, auch wenn der Gläubiger nichts angemeldet hat. -/
theorem frage_alle_schulden_weg :
    let b := Restschuldbefreiung.befreit true
    b .strafeOderSchenkung ⟨.nein, .nein, .nein⟩ = .ausgeschlossen ∧ b .insolvenzforderung ⟨.ja, .nein, .nein⟩ = .ausgeschlossen ∧ b .insolvenzforderung ⟨.nein, .ja, .nein⟩ = .ausgeschlossen ∧ b .insolvenzforderung ⟨.nein, .nein, .nein⟩ = .besteht ∧ b .masseforderung ⟨.nein, .nein, .nein⟩ = .nichtGeregelt := by
  decide

/-- **Frage:** Ich habe für den Kredit meines Sohnes gebürgt. Er ist jetzt durch das Abschöpfungsverfahren schuldenfrei. Kann die Bank noch von mir Geld verlangen?
    **Antwort:** Ja. Seine Befreiung hilft Ihnen nicht, Sie haften für den Rest weiter (§ 214 Insolvenzordnung). Was Sie zahlen, können Sie von Ihrem Sohn auch nicht zurückverlangen. Können Sie nicht zahlen, reden Sie früh mit der Bank und mit der Schuldenberatung. Wussten Sie bei der Unterschrift nicht, wie schlecht es um seine Finanzen stand, lassen Sie die Bürgschaft prüfen. -/
theorem frage_buergschaft_sohn : Restschuldbefreiung.Verlangen.moeglich .bankVonBuergin = true ∧ Restschuldbefreiung.Verlangen.moeglich .buerginVonSchuldner = false := by
  decide

/-- **Frage:** Der Vater meines Kindes ist im Abschöpfungsverfahren und schuldet noch Unterhalt von früher. Darf ich seinen Lohn pfänden?
    **Antwort:** Ja, aber nur den Teil, der bei Unterhalt zusätzlich pfändbar ist (§ 206 Insolvenzordnung, § 291b Exekutionsordnung). Für den laufenden Unterhalt seit der Eröffnung gilt die Sperre nicht. Warten Sie mit den alten Rückständen nicht: Wird er am Ende schuldenfrei, fallen auch sie weg, außer er hat vorsätzlich und strafbar nicht gezahlt (§ 215 Insolvenzordnung). Schreiben Sie schon in den Antrag, warum die Sperre nicht gilt, und legen Sie Belege bei. Die Kinder- und Jugendhilfe hilft dabei kostenlos. -/
theorem frage_alter_unterhalt :
    (AbschoepfungGlaeubiger.Glaeubiger.insolvenz true).darf .unterhaltsteil = true ∧ (AbschoepfungGlaeubiger.Glaeubiger.insolvenz true).darf .fuerTreuhaender = false ∧ AbschoepfungGlaeubiger.Glaeubiger.neu.darf .unterhaltsteil = true ∧ AbschoepfungGlaeubiger.bewilligen (.insolvenz true) .unterhaltsteil false true = .besteht ∧ AbschoepfungGlaeubiger.bewilligen (.insolvenz true) .unterhaltsteil false false = .ausgeschlossen ∧ AbschoepfungGlaeubiger.bewilligen (.insolvenz false) .unterhaltsteil false true = .ausgeschlossen ∧ Restschuldbefreiung.befreit true .insolvenzforderung ⟨.nein, .nein, .nein⟩ = .besteht ∧ Restschuldbefreiung.befreit true .insolvenzforderung ⟨.ja, .nein, .nein⟩ = .ausgeschlossen := by
  decide

/-- **Frage:** Mein Schuldner ist seit einem Jahr schuldenfrei. Jetzt erfahre ich, dass er damals eine große Erbschaft verschwiegen hat. Kann ich noch etwas tun?
    **Antwort:** Ja. Als Insolvenzgläubiger können Sie den Widerruf der Restschuldbefreiung beantragen, innerhalb von zwei Jahren, seit sie rechtskräftig ist (§ 216 Insolvenzordnung). Sie müssen glaubhaft machen, dass er es vorsätzlich verschwiegen hat, dass die Gläubiger dadurch erheblich weniger bekommen haben und dass Sie bis zum Ende der Laufzeit nichts davon wussten. Warten Sie nicht bis zum letzten Tag und holen Sie Belege aus dem Verlassenschaftsverfahren. -/
theorem frage_erbschaft_verschwiegen :
    let e := fun (a : Restschuldbefreiung.Widerrufsantrag) => a.erfolgreich .abschoepfungsplan ⟨2032, 4, 1⟩
    e Restschuldbefreiung.widerruf = .ja ∧ e { Restschuldbefreiung.widerruf with tag := ⟨2034, 5, 2⟩ } = .nein ∧ e { Restschuldbefreiung.widerruf with unkenntnis := .nein } = .nein ∧ e { Restschuldbefreiung.widerruf with grund := .verstoss (.behalten .vonTodesWegen) .nein .ja } = .nein := by
  decide +kernel

/-- **Frage:** Eine deutsche Firma mit Büro und Angestellten in Wien schuldet mir Geld. In Deutschland läuft schon ihr Insolvenzverfahren. Kann es auch in Österreich eines geben?
    **Antwort:** Ja, ein Sekundärverfahren, weil sie hier eine Niederlassung hat; es erfasst nur das Vermögen in Österreich (Art 3 EU-Insolvenzverordnung, § 220 Insolvenzordnung). Hätte sie hier nur ein Konto oder eine Wohnung, ginge das nicht. Der deutsche Verwalter kann das vermeiden, wenn er den Gläubigern der Niederlassung dieselben Rechte zusichert und sie mit Mehrheit zustimmen. Mitstimmen dürfen Sie nur, wenn Ihre Forderung aus dem Betrieb des Wiener Büros stammt und Sie sie rechtzeitig beim österreichischen Gericht anmelden. Melden Sie sie unabhängig davon auch in Deutschland an. -/
theorem frage_deutsche_firma :
    InsolvenzInternational.ausspruch true .andererMitgliedstaat true true false = .art .sekundaer ∧ InsolvenzInternational.ausspruch true .andererMitgliedstaat false true false = .keinVerfahren ∧ InsolvenzInternational.lieferant.betrag = some 2000000 ∧ ({ InsolvenzInternational.lieferant with angemeldet := false }).betrag = some 0 ∧ ({ InsolvenzInternational.lieferant with wer := .anderer }).betrag = some 0 := by
  decide

end AustrianLawLean.Fragen.InsolvenzAbschoepfung
