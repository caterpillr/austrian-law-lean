import AustrianLawLean.NOeSHAG.Berechtigung
import AustrianLawLean.NOeSHAG.Einsatz
import AustrianLawLean.NOeSHAG.Kuerzung
import AustrianLawLean.NOeSHAG.Leistungen
import AustrianLawLean.NOeSHAG.Deckel
import AustrianLawLean.NOeSHAG.Ruhen

/-!
# Fragen: Sozialhilfe in Niederösterreich (Anspruch, Einsatz, Kürzung, Höhe)

Beispielfragen an die Module `NOeSHAG.Berechtigung`, `NOeSHAG.Einsatz`, `NOeSHAG.Kuerzung`, `NOeSHAG.Leistungen`, `NOeSHAG.Deckel` und `NOeSHAG.Ruhen`. Die
Antworten gelten im Modell (siehe Dateiköpfe), nach der seit 2026 geltenden Fassung. Beträge in den Fragen sind Beispiele; die wirklichen
Richtsätze setzt die Verordnung der Landesregierung fest. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeNiederoesterreich

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ich bin subsidiär schutzberechtigt und in Niederösterreich in Not. Bekomme ich Sozialhilfe des Landes?
    **Antwort:** Nein. Subsidiär Schutzberechtigte sind ausgeschlossen (§ 5 Abs 4 Z 4 NÖ SAG); sie erhalten Leistungen aus der
    Grundversorgung. -/
theorem subsidiaer_kein_anspruch :
    NOeSHAG.Berechtigung.anspruch ⟨2026, 7, 1⟩ ⟨.ja, true, .ja, .subsidiaerSchutzberechtigt, ⟨false, 0, false⟩⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ich bin aus Deutschland, seit April 2026 in Niederösterreich, habe hier nie gearbeitet und gehöre auch nicht zur Familie einer
    erwerbstätigen Person. Kann ich im Juli Sozialhilfe bekommen?
    **Antwort:** Nein. Unionsbürger ohne Arbeitnehmer- oder Selbständigeneigenschaft sind in den ersten drei Monaten und auch danach
    ausgeschlossen (§ 5 Abs 4 Z 1). Anders nur, wenn Sie seit fünf Jahren hier sind und ein Daueraufenthaltsrecht haben; dann ist die
    Frage offen. -/
theorem unionsbuerger_ohne_arbeit :
    NOeSHAG.Berechtigung.personenkreis ⟨2026, 7, 15⟩ (.ewr .nein ⟨2026, 4, 1⟩ .ja .ja) = .nein := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Ich habe einen Aufenthaltstitel, den das Gesetz nicht aufzählt, und lebe seit 2019 rechtmäßig hier. Bin ich damit
    ausgeschlossen?
    **Antwort:** Offen. Die Aufzählung in § 5 Abs 2 ist nach dem Verwaltungsgerichtshof nicht abschließend (Ra 2021/10/0042); ob Ihr
    Titel dauerhaft genug ist, entscheidet das Gesetz an dieser Stelle nicht. -/
theorem anderer_titel :
    NOeSHAG.Berechtigung.personenkreis ⟨2026, 7, 1⟩ (.sonstigerTitel ⟨2019, 1, 1⟩ .offen) = .offen := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Ich habe mein Arbeitsverhältnis selbst gekündigt, es endete am 31. März 2026. Gelte ich für die Sozialhilfe am 15. April als
    arbeitsbereit?
    **Antwort:** Nein. Wer selbst gelöst hat, gilt in den ersten vier Wochen nach dem Ende jedenfalls als nicht bereit (§ 9 Abs 6 Z 1), außer
    er ist nach § 9 Abs 7 vom Arbeitseinsatz ausgenommen. Ab dem 29. April zählt wieder Ihre Bereitschaft. -/
theorem selbstkuendigung :
    NOeSHAG.Einsatz.bereit ⟨2026, 4, 15⟩ (some ⟨2026, 3, 31⟩) false .ja = some .nein ∧
      NOeSHAG.Einsatz.bereit ⟨2026, 4, 29⟩ (some ⟨2026, 3, 31⟩) false .ja = some .ja := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Mein Kind wird am 1. Juli 2026 drei Jahre alt, und es gibt keinen Betreuungsplatz. Befreit mich das Kind auch ab dann noch vom
    Arbeitseinsatz?
    **Antwort:** Nein. Die Ausnahme des § 9 Abs 7 Z 2 gilt nur, solange das Kind das dritte Lebensjahr noch nicht vollendet hat. Ob Ihnen eine
    Stelle zumutbar ist (Abs 4) oder ein anderer gewichtiger Grund vorliegt (Z 8), ist damit nicht gesagt. -/
theorem kind_drei_jahre :
    NOeSHAG.Einsatz.arbeitVerlangbar ⟨2026, 7, 1⟩
        ⟨.ja, true, false, some ⟨2023, 7, 1⟩, true, 0, false, false, false, false, false, false, .nein⟩ = some .ja ∧
      NOeSHAG.Einsatz.arbeitVerlangbar ⟨2026, 6, 30⟩
        ⟨.ja, true, false, some ⟨2023, 7, 1⟩, true, 0, false, false, false, false, false, false, .nein⟩ = some .nein := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Ich habe Schmerzengeld auf demselben Konto wie mein Erspartes. Zählt es als Vermögen?
    **Antwort:** Ja. Es bleibt nur außer Betracht, wenn es eindeutig abgrenzbar ist und das Kreditinstitut die getrennte Veranlagung
    bestätigt (§ 7 Abs 4). Frei bleiben in jedem Fall 600 % des Netto-Ausgleichszulagenrichtsatzes; das Beispiel nimmt 1 000 Euro als
    Richtsatz. -/
theorem schmerzengeld_vermischt :
    NOeSHAG.Einsatz.einzusetzen ⟨2026, 7, 1⟩ 100000 ⟨600000, 2000000, false⟩ = some 2000000 ∧
      NOeSHAG.Einsatz.einzusetzen ⟨2026, 7, 1⟩ 100000 ⟨600000, 2000000, true⟩ = some 0 := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Ich habe nach dem Zuspruch der Sozialhilfe eine zumutbare Stelle abgelehnt, es dann aber nach einer Woche bereut. Endet die
    Kürzung damit?
    **Antwort:** Nein. Die Kürzung um 50 % dauert für die Weigerung, mindestens jedoch drei Monate (§ 11 Abs 1). Beginnt sie am 1. März 2026
    und gibt es keine Maßnahme des AMS, läuft sie bis Ende Mai. Hat das AMS selbst eine Maßnahme verhängt, kann die Dauer abweichen; das ist
    im Modell offen. -/
theorem weigerung_eine_woche :
    NOeSHAG.Kuerzung.kuerzungsende .arbeitskraft ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 8⟩ 0 = some ⟨2026, 6, 1⟩ ∧
      NOeSHAG.Kuerzung.gekuerzt ⟨2026, 2, 1⟩ true .arbeitskraft 80000 = some 40000 := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Ich lehne eine zumutbare Stelle ab, bevor mir Sozialhilfe zugesprochen wurde. Wird sie dann um 50 % gekürzt?
    **Antwort:** Nein. Die Kürzung nach § 11 Abs 1 trifft nur Zeiträume, für die schon eine Leistung zugesprochen ist (VwGH Ra 2022/10/0062). Bei
    fehlender Bereitschaft besteht dann aber gar kein Anspruch. Für die Kürzung wegen der Integrationspflichten (Abs 4) gilt diese Voraussetzung
    nicht. -/
theorem vor_zuspruch :
    NOeSHAG.Kuerzung.gekuerzt ⟨2026, 7, 1⟩ false .arbeitskraft 80000 = none := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Das AMS hat mir das Arbeitslosengeld gesperrt. Gleicht die Sozialhilfe das aus?
    **Antwort:** Nein. Es gibt höchstens so viel, wie ohne die Sperre zustünde (§ 11 Abs 2), außer Sie sind nach § 9 Abs 7 vom Arbeitseinsatz
    ausgenommen. Zusätzlich gelten Sie während der Sperre als nicht arbeitsbereit (§ 9 Abs 6 Z 2), und die Sozialhilfe kann darüber hinaus
    entfallen oder gekürzt werden (§ 11 Abs 1). -/
theorem ams_sperre :
    NOeSHAG.Kuerzung.beiAmsSperre ⟨2026, 7, 1⟩ false 100000 70000 0 = some 30000 ∧
      NOeSHAG.Kuerzung.beiAmsSperre ⟨2026, 7, 1⟩ true 100000 70000 0 = some 100000 := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Ich zahle 500 Euro Miete, der Höchstbetrag für Wohnen ist 400 Euro, und ich bekomme 150 Euro Wohnzuschuss. Wird der Zuschuss vom
    Höchstbetrag abgezogen, sodass mir nur 250 Euro Sozialhilfe fürs Wohnen bleiben?
    **Antwort:** Ja. Bei Aufwand über dem Höchstbetrag wird der Zuschuss auf den Höchstbetrag angerechnet (§ 14 Abs 2; VwGH Ra 2020/10/0160, zur
    Fassung vor 2026). Läge die Miete bei 300 Euro, zählten die 300 Euro abzüglich Zuschuss (VwGH Ro 2022/10/0028). -/
theorem wohnzuschuss :
    NOeSHAG.Leistungen.wohnbetrag 40000 50000 15000 = 25000 := by decide

/-- **Frage:** (Sozialhilfe in Niederösterreich) Wir sind drei Erwachsene in einem Haushalt, keiner ist vom Arbeitseinsatz befreit. Bekommen wir alle zusammen mehr als
    175 % des Richtsatzes als Geldleistung?
    **Antwort:** Nein. Bei drei Erwachsenen (70 %, 70 %, 45 %) wird anteilig auf 175 % gekürzt (§ 16 Abs 1 und 2). Sind es sehr viele,
    kann die 20-%-Untergrenze die Grenze sprengen. -/
theorem drei_erwachsene :
    NOeSHAG.Deckel.summeMit (NOeSHAG.Deckel.faktor 1000 [⟨420, 280, false⟩, ⟨420, 280, false⟩, ⟨270, 180, false⟩])
      [⟨420, 280, false⟩, ⟨420, 280, false⟩, ⟨270, 180, false⟩] = 1750 := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Bekomme ich den Behindertenzuschlag, wenn ich keinen Behindertenpass habe, die Behinderung aber feststeht?
    **Antwort:** Nein. Der Zuschlag von 18 % setzt den Behindertenpass voraus und gilt ab dessen Gültigkeit (§ 14 Abs 4, VwGH Ro
    2022/10/0027). -/
theorem zuschlag_ohne_pass :
    NOeSHAG.Leistungen.zuschlagBehinderung none ⟨2026, 7, 1⟩ = 0 := by decide

/-- **Frage:** (Sozialhilfe in Niederösterreich) Ich bekomme seit 1. März 2026 erstmals und ohne Unterbrechung Sozialhilfe und fange am 1. April zu arbeiten an. Bleibt ein Teil des Lohns anrechnungsfrei?
    **Antwort:** Ja, 35 % des Nettoeinkommens, höchstens zwölf Monate lang (§ 17 Abs 1 und 2), sofern es keine gemeinnützige Hilfstätigkeit
    ist. -/
theorem freibetrag_nach_einem_monat :
    NOeSHAG.Leistungen.freibetragBerechtigt ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true false = some true ∧
      NOeSHAG.Leistungen.freibetrag 100000 12 = 35000 := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Meine befristete Sozialhilfe lief am 31. März 2026 aus, ich stelle den neuen Antrag am 4. Mai. Geht es ohne Lücke weiter?
    **Antwort:** Ja, wenn die Anspruchsvoraussetzungen weiter vorliegen und die Verspätung nicht vorwerfbar ist: Der Antrag liegt innerhalb von sechs Wochen nach dem Ende (§ 12 Abs 9). -/
theorem verspaeteter_antrag :
    NOeSHAG.Leistungen.weiterOhneUnterbrechung ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ ⟨2026, 5, 4⟩ .ja .nein false = some .ja := by decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Ich bin vom 10. März bis 5. Mai 2026 im Spital, das die Krankenkasse bezahlt. Ruht meine Sozialhilfe für März?
    **Antwort:** Nein. Im Eintritts- und im Austrittsmonat ruht sie nicht (§ 28 Abs 1 Z 1); für April ruht sie, außer beim Wohnbedarf, wenn
    die Wohnung weiter gebraucht wird (Abs 2). -/
theorem spital_maerz :
    NOeSHAG.Ruhen.ruhtStationaer ⟨2026, 3, 10⟩ ⟨2026, 5, 5⟩ true (NOeSHAG.Ruhen.monatsZahl ⟨2026, 3, 1⟩) = some false ∧
      NOeSHAG.Ruhen.ruhtStationaer ⟨2026, 3, 10⟩ ⟨2026, 5, 5⟩ true (NOeSHAG.Ruhen.monatsZahl ⟨2026, 4, 1⟩) = some true := by
  decide +kernel

/-- **Frage:** (Sozialhilfe in Niederösterreich) Ich war dieses Jahr insgesamt zehn Tage im Ausland. Ruht deshalb meine Sozialhilfe?
    **Antwort:** Nein. Wer sich im Kalenderjahr nicht länger als zwei Wochen im Ausland aufhält, bei dem tritt kein Ruhen ein (§ 28 Abs 1
    Z 3). -/
theorem zehn_tage_ausland : NOeSHAG.Ruhen.ruhtAusland 10 10 = .nein := by decide

end AustrianLawLean.Fragen.SozialhilfeNiederoesterreich
