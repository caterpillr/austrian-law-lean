import AustrianLawLean.IO.PrivatinsolvenzEigenverwaltung
import AustrianLawLean.IO.PrivatinsolvenzVerlauf
import AustrianLawLean.IO.ZahlungsplanAenderung

/-!
# Fragen zu Privatkonkurs und Zahlungsplan

§§ 181 bis 198 IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzPrivat

open _root_.AustrianLawLean.IO

/-- **Frage:** Ich habe 50.000 Euro Schulden. Von meinem Lohn sind 100 Euro im Monat pfändbar, Sonderzahlungen bekomme ich keine. Genügt es, wenn ich den Gläubigern zusammen 3.600 Euro anbiete?
    **Antwort:** Ja, damit das Gericht darüber abstimmen lässt. Sie müssen mindestens so viel anbieten, wie in den nächsten drei Jahren pfändbar ist, und dürfen es auf höchstens sieben Jahre verteilen (§ 194 Insolvenzordnung). Ob das reicht, entscheiden die Gläubiger mit Mehrheit; viele verlangen mehr. Könnten Sie mehr verdienen, zählt das höhere Einkommen. Eine anerkannte Schuldenberatung rechnet das kostenlos mit Ihnen durch. -/
theorem frage_wie_viel_anbieten :
    Schuldenregulierung.mindestbetrag ⟨2027, 1, 4⟩ 10000 0 = 360000 ∧ (⟨360000, 360000, .nein⟩ : Schuldenregulierung.Angebot).genuegt = .ja ∧ (⟨359999, 360000, .nein⟩ : Schuldenregulierung.Angebot).genuegt = .nein ∧ Schuldenregulierung.inSiebenJahren ⟨2027, 3, 10⟩ ⟨2034, 3, 10⟩ = .ja ∧ Schuldenregulierung.inSiebenJahren ⟨2027, 3, 10⟩ ⟨2034, 3, 11⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ich lebe von der Mindestpension, pfändbar ist nichts. Kann ich trotzdem einen Zahlungsplan vorlegen?
    **Antwort:** Ja. Wer in den nächsten drei Jahren voraussichtlich kein pfändbares Einkommen hat oder nur geringfügig mehr als das Existenzminimum, muss keine Zahlungen anbieten (§ 194 Insolvenzordnung). Stimmen die Gläubiger nicht zu, kommt das Abschöpfungsverfahren in Frage. Beantragen Sie es spätestens zusammen mit dem Zahlungsplan. -/
theorem frage_nichts_pfaendbar :
    (⟨0, Schuldenregulierung.mindestbetrag ⟨2027, 1, 4⟩ 0 0, .nein⟩ : Schuldenregulierung.Angebot).genuegt = .ja ∧ (⟨0, 36000, .ja⟩ : Schuldenregulierung.Angebot).genuegt = .ja ∧ Schuldenregulierung.weg Schuldenregulierung.unbedenklich .nein [] .nein .nein .abgelehnt = .abschoepfungPruefen := by
  decide

/-- **Frage:** Kann ich im Privatkonkurs meine Eigentumswohnung behalten, wenn ich einen Zahlungsplan anbiete?
    **Antwort:** Nein, in der Regel nicht. Über den Zahlungsplan darf erst abgestimmt werden, wenn Ihr Vermögen verkauft ist (§ 193 Insolvenzordnung). Anders ist es nur, wenn sich die Wohnung nicht verwerten lässt, etwa weil ein Verkaufsverbot zugunsten eines Angehörigen im Grundbuch steht. Wollen Sie sie behalten, prüfen Sie einen Sanierungsplan: Er verlangt mindestens 20 Prozent, für Private in bis zu fünf Jahren. -/
theorem frage_wohnung_behalten :
    Schuldenregulierung.tagsatzung [.verwertbar] = .ausgeschlossen ∧ Schuldenregulierung.tagsatzung [.verwertet] = .besteht ∧ Schuldenregulierung.tagsatzung [.unverwertbar] = .besteht ∧ Sanierung.angebotZulaessig ⟨200, 60, true⟩ = true ∧ Sanierung.angebotZulaessig ⟨199, 60, true⟩ = false := by
  decide

/-- **Frage:** Der Bank gehören drei Viertel meiner Schulden, und sie stimmt gegen meinen Zahlungsplan. Bin ich gescheitert?
    **Antwort:** Nein, aber der Zahlungsplan ist so nicht angenommen: Es braucht die Mehrheit der anwesenden Gläubiger und mehr als die Hälfte ihrer Forderungen (§ 147 Insolvenzordnung). Fehlt nur eine der beiden Mehrheiten, können Sie noch in derselben Sitzung bei Gericht eine zweite Abstimmung verlangen, danach nicht mehr. Lehnen die Gläubiger endgültig ab, entscheidet das Gericht über das Abschöpfungsverfahren. Das geht nur, wenn Sie es spätestens mit dem Zahlungsplan beantragt haben. -/
theorem frage_bank_dagegen :
    let abst := Sanierung.abstimmung [⟨7500000, true, false, false⟩, ⟨1500000, true, true, false⟩, ⟨1000000, true, true, false⟩]
    abst = .neuerlicheTagsatzungBegehrbar ∧ Schuldenregulierung.weg Schuldenregulierung.unbedenklich .nein [] .nein .ja abst = .neuerlicheTagsatzung ∧ Schuldenregulierung.weg Schuldenregulierung.unbedenklich .nein [] .nein .nein abst = .abschoepfungPruefen ∧ Schuldenregulierung.weg Schuldenregulierung.unbedenklich .nein [] .nein .nein .abgelehnt = .abschoepfungPruefen := by
  decide

/-- **Frage:** Ich habe meinen Job verloren und kann die Raten meines Zahlungsplans nicht mehr zahlen. Leben jetzt alle Schulden wieder auf?
    **Antwort:** Nein, nicht sofort. Sind Sie nicht selbst schuld, können Sie einen neuen Zahlungsplan und das Abschöpfungsverfahren beantragen, am besten gleich, spätestens 14 Tage nach der ersten Mahnung eines Gläubigers (§ 198 Insolvenzordnung). Erst wenn der neue Plan nicht bestätigt und auch das Abschöpfungsverfahren abgelehnt wird, leben die Schulden wieder auf; ohne rechtzeitigen Antrag schon nach einer erfolglosen Mahnung. Sieht Ihr Plan für diesen Fall schon eine niedrigere Quote vor, gilt diese. Gehen Sie sofort zur Schuldenberatung. -/
theorem frage_job_verloren :
    let n := ZahlungsplanAenderung.neuerAntrag ⟨.ja, .nein, .nein⟩ .nein
    n [⟨⟨2028, 9, 4⟩, true⟩] ⟨2028, 9, 18⟩ = .besteht ∧ n [⟨⟨2028, 9, 4⟩, true⟩] ⟨2028, 9, 19⟩ = .ausgeschlossen ∧ n [] ⟨2028, 9, 1⟩ = .besteht ∧ ZahlungsplanAenderung.neuerAntrag ⟨.ja, .ja, .nein⟩ .nein [] ⟨2028, 9, 1⟩ = .ausgeschlossen ∧ ZahlungsplanAenderung.neuerAntrag ⟨.ja, .nein, .ja⟩ .nein [] ⟨2028, 9, 1⟩ = .ausgeschlossen ∧
    ZahlungsplanAenderung.auflebt .ja (.beides .laeuft .laeuft) = .nein ∧ ZahlungsplanAenderung.auflebt .ja (.beides .gescheitert .laeuft) = .nein ∧ ZahlungsplanAenderung.auflebt .ja (.beides .gescheitert .gescheitert) = .ja ∧ ZahlungsplanAenderung.auflebt .ja .nichts = .ja := by
  decide +kernel

/-- **Frage:** Das Gericht hat mir geschrieben, dass mein Schuldner in Privatkonkurs ist. Ich habe nichts angemeldet, und jetzt gibt es einen Zahlungsplan. Bekomme ich noch meine Quote?
    **Antwort:** Nein. Wer vom Gericht verständigt wurde und bis zur Abstimmung nicht anmeldet, bekommt nichts (§ 197 Insolvenzordnung). Haben Sie vom Verfahren nichts gewusst, steht Ihnen die Quote zu, soweit der Schuldner sie sich leisten kann; melden Sie sich, solange der Plan läuft, jedenfalls binnen drei Jahren ab seiner Annahme. Haben Sie es anders als vom Gericht erfahren, ist das nicht geklärt. Fehlt die Forderung nur durch die Schuld des Schuldners im Plan, können Sie den vollen Betrag verlangen (§ 156). -/
theorem frage_nicht_angemeldet :
    let a := ZahlungsplanAenderung.anspruch ZahlungsplanAenderung.beispiel none
    a .verstaendigt .nein .ja .ja = .nichts ∧ a .anderswoher .nein .ja .ja = .offen ∧ a .verstaendigt .ja .nein .ja = .voll ∧ a .keine .nein .ja .ja = .quoteNachEinkommen ∧ a .keine .nein .ja .nein = .nichts ∧ ZahlungsplanAenderung.anspruch ZahlungsplanAenderung.beispiel (some ⟨2027, 5, 31⟩) .verstaendigt .nein .ja .ja = .quote ∧
    ({ ZahlungsplanAenderung.beispiel with ende := ⟨2027, 7, 1⟩ } : ZahlungsplanAenderung.Plan).nochZeit ⟨2030, 5, 1⟩ ⟨2030, 6, 1⟩ = .ja := by
  decide

/-- **Frage:** Mein Zahlungsplan läuft seit einem Jahr. Jetzt pfändet ein alter Gläubiger mit einem Urteil von früher meinen Lohn. Er hatte nichts angemeldet. Darf er das?
    **Antwort:** Nein, in der Regel nicht. Er braucht zuerst einen Beschluss des Insolvenzgerichts, wie viel von der Quote Sie ihm nach Ihrem Einkommen zahlen können (§ 197 Insolvenzordnung). Beantragen Sie beim Exekutionsgericht sofort, dass die Pfändung eingestellt wird, und legen Sie den Zahlungsplan bei. Anders ist es, wenn er behauptet, dass seine Forderung nur durch Ihre Schuld im Plan fehlt; dann holen Sie sich gleich Hilfe bei der Schuldenberatung oder einem Anwalt. -/
theorem frage_alter_glaeubiger_pfaendet :
    ZahlungsplanAenderung.exekution .alt false false false = .ausgeschlossen ∧ ZahlungsplanAenderung.exekution .alt true false false = .besteht ∧ ZahlungsplanAenderung.exekution .alt false false true = .besteht ∧ ZahlungsplanAenderung.vorlaeufig .alt .schuldner = .besteht ∧ ZahlungsplanAenderung.zuZahlenCent 100000 (some (500000, 460000)) = 40000 := by
  decide

/-- **Frage:** Ich bin im Privatkonkurs und verwalte mein Vermögen selbst. Darf ich mein altes Auto verkaufen?
    **Antwort:** Nein, verkaufen Sie nicht selbst. Das Gesetz sieht dafür den Gerichtsvollzieher vor (§ 190 Insolvenzordnung); ob Sie mit Zustimmung des Gerichts selbst verkaufen dürfen, ist offen. Fragen Sie beim Gericht; ohne Zustimmung ist der Verkauf gegenüber den Gläubigern unwirksam (§ 187). Ihre Post bekommen Sie weiter selbst, den pfändbaren Teil des Lohns dürfen Sie nie annehmen. -/
theorem frage_auto_verkaufen :
    let d := PrivatinsolvenzEigenverwaltung.darf ⟨2027, 3, 1⟩ .eigenverwaltung
    d .keine .verwertung = some .ausgeschlossen ∧ d .einzeln .verwertung = some .offen ∧ PrivatinsolvenzEigenverwaltung.kannVornehmen ⟨2027, 3, 1⟩ true .beweglicheSachen .gerichtsvollzieher = some .besteht ∧ d .keine .post = some .besteht ∧ d .einzeln .pfaendbarerLohn = some .ausgeschlossen := by
  decide

/-- **Frage:** Eine Bank hat meinen Privatkonkurs beantragt. Darf mir der Stromanbieter wegen alter Rechnungen den Vertrag kündigen?
    **Antwort:** Nein, solange Sie die laufenden Rechnungen zahlen und den Strom für Ihre Wohnung brauchen (§§ 25a, 184a Insolvenzordnung). Dasselbe gilt für die Miete einer Wohnung, die Sie und Ihre Familie dringend brauchen. Der Schutz endet, wenn Sie selbst einen Sanierungsplan, einen Zahlungsplan oder das Abschöpfungsverfahren beantragen und das Gericht das Ende dieser Phase bekannt macht. Aus anderen wichtigen Gründen kann trotzdem gekündigt werden, etwa bei groben Schäden an der Wohnung, und auch dann, wenn der Vertragspartner nur so schwere eigene Nachteile abwenden kann. -/
theorem frage_strom_abdrehen :
    let a := PrivatinsolvenzVerlauf.aufloesen PrivatinsolvenzVerlauf.beispiel
    a ⟨2027, 5, 1⟩ (.versorgung .ja) .ja .verzugVorEroeffnung .keine = .ausgeschlossen ∧ a ⟨2027, 5, 1⟩ (.versorgung .ja) .nein .verzugVorEroeffnung .keine = .nichtGeregelt ∧ a ⟨2027, 5, 1⟩ (.wohnung .ja) .ja .verzugVorEroeffnung .keine = .ausgeschlossen ∧ a ⟨2027, 5, 1⟩ (.wohnung .ja) .ja (.anderer .ja) .keine = .nichtGeregelt ∧ a ⟨2027, 5, 1⟩ (.wohnung .ja) .ja .keinWichtiger (.schwereNachteile .ja) = .nichtGeregelt ∧ a ⟨2027, 5, 15⟩ (.versorgung .ja) .ja .keinWichtiger .keine = .nichtGeregelt := by
  decide

/-- **Frage:** Mein Zahlungsplan ist bestätigt, aber die Kosten des Verfahrens sind noch offen. Kann der ganze Plan deshalb scheitern?
    **Antwort:** Ja. Das Gericht setzt Ihnen für diese Kosten eine Frist von höchstens drei Jahren (§ 196 Insolvenzordnung). Zahlen Sie auch nach einer Aufforderung mit mindestens vier Wochen Nachfrist nicht, ist der Plan von selbst nichtig. Die Aufforderung muss Sie davor warnen; danach hilft eine späte Zahlung nicht mehr. Reden Sie also vor dem Ende der Nachfrist mit dem Gericht oder der Schuldenberatung. -/
theorem frage_kosten_offen :
    let m : Schuldenregulierung.Masseschuld := ⟨⟨2029, 6, 1⟩, ⟨2029, 6, 4⟩, ⟨2029, 7, 2⟩, true, none⟩
    Schuldenregulierung.nichtig m ⟨2029, 7, 2⟩ = .nein ∧ Schuldenregulierung.nichtig m ⟨2029, 7, 3⟩ = .ja ∧ Schuldenregulierung.nichtig { m with hinweis := false } ⟨2029, 7, 3⟩ = .nein ∧ Schuldenregulierung.nichtig { m with gezahlt := some ⟨2029, 7, 3⟩ } ⟨2029, 7, 9⟩ = .ja ∧ Schuldenregulierung.fristErlaubt ⟨2027, 7, 15⟩ ⟨2030, 7, 16⟩ = false := by
  decide +kernel

/-- **Frage:** Brauche ich für den Privatkonkurs einen Anwalt?
    **Antwort:** Nein. Eine anerkannte Schuldenberatungsstelle kann Sie im Schuldenregulierungsverfahren vertreten (§ 192 Insolvenzordnung). Sie können den Antrag auch selbst stellen. Nur wenn die Schuldenberatung für Sie ein Rechtsmittel an den Obersten Gerichtshof erhebt, muss zusätzlich ein Anwalt unterschreiben. Haben Sie ein Unternehmen, läuft das Verfahren beim Landesgericht, und die Schuldenberatung kann Sie dort nicht nach dieser Regel vertreten. -/
theorem frage_anwalt :
    let v := PrivatinsolvenzEigenverwaltung.vertreten
    v true .bedienstete .ersteInstanz = .besteht ∧ v true .organ .rekurs = .besteht ∧ v true .organ (.revisionsrekurs false) = .ausgeschlossen ∧ v true .organ (.revisionsrekurs true) = .besteht ∧ v false .bedienstete .ersteInstanz = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.InsolvenzPrivat
