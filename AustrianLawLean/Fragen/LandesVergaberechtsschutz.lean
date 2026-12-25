import AustrianLawLean.KtnVergRSG.Nachpruefung
import AustrianLawLean.SbgVergKG.Nachpruefung
import AustrianLawLean.VbgVergNG.Nachpruefung
import AustrianLawLean.BgldVergRSG.Nachpruefung
import AustrianLawLean.StmkVergRSG.Nachpruefung
import AustrianLawLean.LandesVergabe.Rechtsfolgen

/-!
# Fragen: Nachprüfung von Vergabeentscheidungen vor dem Landesverwaltungsgericht (Kärnten, Salzburg, Vorarlberg, Burgenland, Steiermark)

Beispielfragen an die Module `KtnVergRSG.Nachpruefung`, `SbgVergKG.Nachpruefung`, `VbgVergNG.Nachpruefung`,
`BgldVergRSG.Nachpruefung` und `StmkVergRSG.Nachpruefung` (und den gemeinsamen Rahmen `LandesVergabe.Nachpruefung`) sowie an
`LandesVergabe.Verfuegung`, `LandesVergabe.Feststellung` und `LandesVergabe.Rechtsfolgen`. Die Antworten gelten im
Modell mit den dort genannten Lesarten; wo der Wortlaut zwei Lesarten zulässt, lautet die Antwort ‚Offen‘. Die Gesetze gelten für
Aufträge von Land, Gemeinden und deren Einrichtungen; bei Aufträgen des Bundes ist das Bundesverwaltungsgericht zuständig. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesVergaberechtsschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- **Frage:** Ich habe den Zuschlag nicht bekommen. Die Zuschlagsentscheidung kam in einem 2026 eingeleiteten Vergabeverfahren am
Montag, 2. März 2026, elektronisch, der Zuschlag ist noch nicht erteilt, ein Schlichtungsverfahren führe ich nicht. Reicht es, wenn
ich den Antrag am Freitag, 13. März, stelle?
**Antwort:** Nein. In Kärnten, Salzburg, Burgenland und der Steiermark ist Donnerstag, 12. März, der letzte Tag, in Vorarlberg
sicher nur Mittwoch, 11. März; im Zweifel den früheren Tag nehmen. Zuständig ist das Landesverwaltungsgericht (in Kärnten kann man
vorher die Ombudsstelle anrufen, auch das innerhalb der Frist). Beim Antrag fällt eine Pauschalgebühr an, deren Höhe die
Landesregierung festsetzt (in Vorarlberg höchstens 3.800 Euro je Antrag). Per E-Mail nicht erst nach den Amtsstunden des letzten Tages
schicken; mit der Post genügt die Aufgabe am letzten Tag. Der Antrag allein verhindert den Zuschlag nicht: Dafür zugleich eine einstweilige Verfügung beantragen. Ist der Zuschlag
erteilt, ist die Nachprüfung nicht mehr zulässig. Gilt für Aufträge von Land, Gemeinden und deren Einrichtungen, nicht für Aufträge
des Bundes. -/
theorem frage_zuschlag_nicht_bekommen_nein :
    AustrianLawLean.KtnVergRSG.Nachpruefung.fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung none none
      ⟨2026, 3, 13⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    AustrianLawLean.SbgVergKG.Nachpruefung.fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung none
      ⟨2026, 3, 13⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    AustrianLawLean.BgldVergRSG.Nachpruefung.fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .elektronischOderBekanntmachung none
      ⟨2026, 3, 13⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    AustrianLawLean.StmkVergRSG.Nachpruefung.fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .elektronischOderBekanntmachung none
      ⟨2026, 3, 13⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    AustrianLawLean.VbgVergNG.Nachpruefung.ende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .elektronischOderTelefax none ⟨2026, 3, 13⟩ =
      some (.bis (.offen (⟨2026, 3, 11⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag)) := by
  decide +kernel

/-- **Frage:** In Salzburg langt in einem 2026 eingeleiteten Vergabeverfahren am 2. März 2026 ein Antrag auf Nichtigerklärung ein. Entscheidet das Landesverwaltungsgericht am
20. April 2026 innerhalb der Frist?
**Antwort:** Nein. Sechs Wochen (§ 18) enden am 13. April 2026. Die Bestimmung nennt keine Folge für eine spätere Entscheidung; danach kann beim Verwaltungsgerichtshof ein Fristsetzungsantrag
gestellt werden. -/
theorem frage_sbg_sechs_wochen_nein :
    AustrianLawLean.SbgVergKG.Nachpruefung.entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ = some .nein := by
  decide +kernel

/-- **Frage:** In Vorarlberg wird in einem 2026 eingeleiteten Vergabeverfahren eine Entscheidung am Montag, 2. März 2026,
veröffentlicht. Kann der Antrag am Donnerstag, 12. März 2026, noch gestellt werden?
**Antwort:** Offen. Ob der Tag der Veröffentlichung mitzählt, ist unklar: Sicher ist nur Mittwoch, 11. März. -/
theorem frage_vbg_veroeffentlichung_offen :
    AustrianLawLean.VbgVergNG.Nachpruefung.ende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .veroeffentlichung none ⟨2026, 3, 12⟩
      = some (.bis (.offen (⟨2026, 3, 11⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag)) := by
  decide +kernel

/-- **Frage:** In Vorarlberg wird 2026 ein Auftrag am Montag, 2. März, bekanntgemacht, die Angebotsfrist läuft bis Donnerstag,
12. März. Kann man die Ausschreibung noch am Montag, 9. März, anfechten?
**Antwort:** Offen. Nach dem Wortlaut geht es bis Donnerstag, 5. März (siebter Tag vor Ende der Angebotsfrist), im Zweifel einen Tag
früher. Ob die zehn Tage ab der Bekanntmachung mehr Zeit geben, sagt das Gesetz nicht. -/
theorem frage_vbg_ausschreibung_offen :
    AustrianLawLean.VbgVergNG.Nachpruefung.ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 12⟩ .veroeffentlichung false none
      ⟨2026, 3, 9⟩ = some (.bis (.offen (⟨2026, 3, 5⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag)) := by
  decide +kernel

/-- **Frage:** Im Burgenland wird in einem Vergabeverfahren, das im Juni 2018 eingeleitet wurde, eine Entscheidung elektronisch
übermittelt. Welche Nachprüfungsfrist gilt dafür?
**Antwort:** Offen. Das Verfahren ist nach der Rechtslage bei seiner Einleitung zu Ende zu führen (§ 25 Abs 4); diese frühere Fassung
ist nicht modelliert. -/
theorem frage_bgld_altes_verfahren_offen :
    AustrianLawLean.BgldVergRSG.Nachpruefung.frist ⟨2018, 6, 1⟩ .elektronischOderBekanntmachung = none := by
  decide +kernel

/-- **Frage:** In der Steiermark wird bei einem 2026 eingeleiteten Verhandlungsverfahren ohne vorherige Bekanntmachung aus dringlichen, zwingenden Gründen im Nachprüfungsverfahren
eine einstweilige Verfügung erlassen. Ist am 14. April 2026 noch rechtzeitig entschieden, wenn der Antrag am 2. März 2026 eingelangt ist?
**Antwort:** Nein. Hier gilt die Frist von sechs Wochen (§ 11 Abs 2); sie endet am 13. April 2026. -/
theorem frage_stmk_dringlich_nein :
    AustrianLawLean.StmkVergRSG.Nachpruefung.entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true true = some .nein := by
  decide +kernel

/-- **Frage:** In Kärnten habe ich in einem 2026 eingeleiteten Vergabeverfahren beantragt, dem Auftraggeber den Zuschlag zu untersagen;
die Verständigung ist ihm am 2. März 2026 zugegangen. Ist ein Zuschlag am 4. März nichtig, bevor über den Antrag entschieden ist?
**Antwort:** Ja. Der Antrag hat bis zur Entscheidung aufschiebende Wirkung; ein Zuschlag in dieser Zeit ist nichtig (§ 22 Abs 5). -/
theorem frage_ktn_zuschlag_waehrend_antrag_ja :
    AustrianLawLean.LandesVergabe.Verfuegung.verstossFolge .kaernten ⟨2026, 1, 5⟩ [.zuschlag] (some ⟨2026, 3, 2⟩) none
      .zuschlag ⟨2026, 3, 4⟩ .nein = some .nichtig := by
  decide +kernel

/-- **Frage:** Derselbe Antrag in Salzburg, aber gegen den Abschluss einer Rahmenvereinbarung: Ist sie nichtig, wenn der Auftraggeber
sie während der aufschiebenden Wirkung abschließt?
**Antwort:** Offen. Er darf sie nicht abschließen; eine Folge nennt § 20 Abs 5 dafür aber nicht. -/
theorem frage_sbg_rahmenvereinbarung_offen :
    AustrianLawLean.LandesVergabe.Verfuegung.verstossFolge .salzburg ⟨2026, 1, 5⟩ [.rahmenvereinbarung] (some ⟨2026, 3, 2⟩) none
      .rahmenvereinbarung ⟨2026, 3, 4⟩ .nein = some .verbotenOhneFolge := by
  decide +kernel

/-- **Frage:** In Vorarlberg habe ich nur beantragt, den Zuschlag zu untersagen. Darf der Auftraggeber das Verfahren inzwischen
widerrufen, ohne gegen die aufschiebende Wirkung zu verstoßen?
**Antwort:** Ja. Nach § 20 Abs 8 ist nur die Entscheidung gesperrt, deren Untersagung beantragt wurde. -/
theorem frage_vbg_widerruf_ja :
    AustrianLawLean.LandesVergabe.Verfuegung.verstossFolge .vorarlberg ⟨2026, 1, 5⟩ [.zuschlag] (some ⟨2026, 3, 2⟩) none
      .widerruf ⟨2026, 3, 4⟩ .nein = some .nichtErfasst := by
  decide +kernel

/-- **Frage:** In der Steiermark habe ich am 2. März 2026 vom Zuschlag in einem 2026 eingeleiteten Verfahren erfahren. Kann ich am
14. April noch feststellen lassen, dass rechtswidrig vergeben wurde?
**Antwort:** Nein. Die Frist von sechs Wochen (§ 19 Abs 1) endet am 13. April. -/
theorem frage_stmk_feststellung_nein :
    AustrianLawLean.LandesVergabe.Feststellung.antragZulaessig .steiermark ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ .nein false =
      some .nein := by
  decide +kernel

/-- **Frage:** Dieselbe Lage in Kärnten: Ist der Feststellungsantrag am 14. April noch rechtzeitig, wenn der Verstoß nicht im
Nachprüfungsverfahren geltend zu machen war?
**Antwort:** Ja. Dort gelten sechs Monate (§ 26 Abs 2), also bis 2. September. -/
theorem frage_ktn_feststellung_ja :
    AustrianLawLean.LandesVergabe.Feststellung.antragZulaessig .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ .nein false =
      some .ja := by
  decide +kernel

/-- **Frage:** Im Burgenland lief mein Nachprüfungsverfahren, als der Zuschlag am 2. März 2026 erteilt wurde; davon erfahren habe ich erst
am 1. Dezember 2026. Kann ich es noch als Feststellungsverfahren weiterführen lassen?
**Antwort:** Nein. Der Antrag muss längstens innerhalb von sechs Monaten nach dem Zuschlag gestellt werden (§ 12 Abs 4); der letzte
Tag war der 2. September 2026. -/
theorem frage_bgld_fortfuehrung_nein :
    AustrianLawLean.LandesVergabe.Feststellung.fortfuehrungEnde .burgenland ⟨2026, 1, 5⟩ ⟨2026, 12, 1⟩ ⟨2026, 3, 2⟩ 0 =
      some (.am (⟨2026, 9, 2⟩ : Datum).toTag) := by
  decide +kernel

/-- **Frage:** In Vorarlberg wurde im Unterschwellenbereich rechtswidrig vergeben. Ordnet das Gesetz dafür eine Geldbuße an?
**Antwort:** Nein. § 16 ordnet eine Geldbuße nur für den Oberschwellenbereich an; für den Unterschwellenbereich nennt er nichts. -/
theorem frage_vbg_geldbusse_nein :
    AustrianLawLean.LandesVergabe.Rechtsfolgen.geldbusseVorarlberg ⟨2026, 1, 5⟩ false .nichtig false = none := by
  decide +kernel

/-- **Frage:** In Salzburg, Oberschwellenbereich, Auftragssumme 1 Million Euro, wird der Vertrag teilweise aufgehoben und ein Teil von
400.000 Euro bleibt aufrecht. Darf die Geldbuße 100.000 Euro betragen?
**Antwort:** Nein. Die Höchstgrenze von 20 Prozent wird dort vom aufrechten Teil gerechnet (§ 26 Abs 10), also höchstens 80.000 Euro. -/
theorem frage_sbg_geldbusse_nein :
    AustrianLawLean.LandesVergabe.Rechtsfolgen.geldbusseUnterHoechstgrenze .salzburg ⟨2026, 1, 5⟩ true 100000000 40000000 10000000 =
      some .nein := by
  decide +kernel

/-- **Frage:** Ein Auftraggeber in Kärnten hat im Unterschwellenbereich rechtswidrig widerrufen. Ist der Widerruf für unwirksam zu
erklären, wenn ich das beantrage und das Interesse der Bieter an der Fortführung überwiegt?
**Antwort:** Ja. § 29 verlangt den Antrag und das Überwiegen; im Unterschwellenbereich genügt die Feststellung, dass der Widerruf
rechtswidrig war. -/
theorem frage_ktn_widerruf_ja :
    AustrianLawLean.LandesVergabe.Rechtsfolgen.widerrufUnwirksam .kaernten ⟨2026, 1, 5⟩ false false .widerrufRechtswidrig true .ja =
      some .ja := by
  decide +kernel

/-- **Frage:** In der Steiermark wurde erst nach der Zeitschranke festgestellt, dass rechtswidrig vergeben wurde. Muss deshalb eine
Geldbuße verhängt werden?
**Antwort:** Offen. Anders als in Kärnten ordnet § 22 Abs 8 das für verspätete Anträge nicht an; dass keine zu verhängen ist, sagt er
auch nicht. -/
theorem frage_stmk_spaet_geldbusse_offen :
    AustrianLawLean.LandesVergabe.Rechtsfolgen.geldbusseZuVerhaengen .steiermark ⟨2026, 1, 5⟩ .aufrecht true = some .offen := by
  decide +kernel

/-- **Frage:** Die Zuschlagsentscheidung kam in Kärnten am 16. März 2020 elektronisch. Welcher war der letzte Tag für den
Nachprüfungsantrag?
**Antwort:** Offen. Im März und April 2020 waren die Fristen durch die COVID-19-Gesetze unterbrochen oder nicht eingerechnet; ein
genaues Datum lässt sich hier nicht angeben. -/
theorem frage_covid_frist_offen :
    AustrianLawLean.KtnVergRSG.Nachpruefung.fristEnde ⟨2020, 3, 2⟩ ⟨2020, 3, 16⟩ false .elektronischOderBekanntmachung none none
      ⟨2020, 3, 20⟩ = none := by
  decide +kernel

end AustrianLawLean.Fragen.LandesVergaberechtsschutz
