import AustrianLawLean.SbgGVBG.Pflichten
import AustrianLawLean.SbgGVBG.Mehrdienst
import AustrianLawLean.SbgGVBG.Zulagen
import AustrianLawLean.SbgGVBG.Wohnung

/-!
# Fragen: Pflichten, Mehrdienst, Zulagen und Dienstwohnung bei Salzburger Gemeinden

Beispielfragen zum Salzburger Gemeinde-Vertragsbedienstetengesetz 2001. Die Antworten gelten im Modell (siehe die Dateiköpfe),
für Zeitpunkte im Jahr 2027 und für Vertragsbedienstete von Gemeinden, die unter das Gesetz fallen (nicht die Landeshauptstadt
Salzburg). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindedienstSbgPflichten

open AustrianLawLean
open AustrianLawLean.Grundlagen

/-- **Frage:** Sie arbeiten bei einer Salzburger Gemeinde. Ihr Cousin (Seitenlinie, vierter Grad) wird Ihr Vorgesetzter. Ist
diese gemeinsame Verwendung verboten?
**Antwort:** Nein. Das Verbot reicht in der Seitenlinie nur bis zum dritten Grad (§ 16 Abs 3). -/
theorem frage_sbg_cousin :
    SbgGVBG.Pflichten.verwendungVerboten ⟨2027, 3, 1⟩ (.seitenlinie 4) true false false = some false := by decide +kernel

/-- **Frage:** Eine Führungsfunktion in einer Salzburger Gemeinde wurde Ihnen zweimal befristet übertragen, zusammen für vier
Jahre. Es ist eine Leitungsfunktion nach der Gemeindeordnung. Darf die Gemeinde ein drittes Mal befristen, für ein halbes Jahr?
**Antwort:** Nein. Höchstens zwei Befristungen sind zulässig, zusammen höchstens fünf Jahre (§ 16a Abs 1). -/
theorem frage_sbg_dritte_befristung :
    SbgGVBG.Pflichten.befristungenZulaessig ⟨2027, 3, 1⟩ true [24, 24, 6] = some false := by decide +kernel

/-- **Frage:** Sie bringen als Kundin oder Kunde einer Bediensteten einer Salzburger Gemeinde wegen ihrer Arbeit ein Geschenk, das
weder eine kleine übliche Aufmerksamkeit noch ein Ehrengeschenk ist. Darf sie es annehmen?
**Antwort:** Nein. Geschenke im Hinblick auf die amtliche Stellung sind verboten (§ 26 Abs 1). -/
theorem frage_sbg_geschenk : SbgGVBG.Pflichten.einordnen true .nein .nein = some .verboten := by decide

/-- **Frage:** Sie arbeiten bei einer Salzburger Gemeinde und leisten an einem Sonntag eine angeordnete Überstunde. Bekommen Sie
dafür einen Freizeitausgleich?
**Antwort:** Nein. An Sonn- und Feiertagen sieht das Gesetz keinen Freizeitausgleich vor (§ 30 Abs 2 bis 4). -/
theorem frage_sbg_gemeinde_sonntag :
    SbgGVBG.Mehrdienst.freizeitMinuten ⟨2027, 3, 7⟩ .ueberstunde true false false false 60 = some 0 := by decide +kernel

/-- **Frage:** Eine Überstunde an einem Werktag wird in einer Salzburger Gemeinde nur in Freizeit ausgeglichen. Ihre Stunden sind nicht
mit einer Verwendungszulage abgegolten, es war kein Empfang. Bekommen Sie für eine Stunde eineinhalb Stunden frei?
**Antwort:** Ja (§ 30 Abs 3). -/
theorem frage_sbg_eineinhalb :
    SbgGVBG.Mehrdienst.freizeitMinuten ⟨2027, 3, 3⟩ .ueberstunde false false false false 60 = some 90 := by decide +kernel

/-- **Frage:** Sie haben am 3. März 2027 in einer Salzburger Gemeinde ohne Anordnung länger gearbeitet, weil niemand erreichbar
war und sonst ein Schaden gedroht hätte. Sie melden das schriftlich erst am 11. März und waren nicht verhindert. Zählt es als
Mehrdienstleistung?
**Antwort:** Nein. Die Meldung war binnen einer Woche fällig (§ 30 Abs 1 Z 4). -/
theorem frage_sbg_spaete_meldung :
    SbgGVBG.Mehrdienst.gleichgehalten ⟨2027, 3, 3⟩ ⟨2027, 3, 11⟩ 0 .ja .ja .ja false = some .nein := by decide +kernel

/-- **Frage:** Ihr Dienst in einer Salzburger Gemeinde dauert an einem Tag genau sechs Stunden. Sie sind weder Amtsleitung
noch in einem Betrieb, und keine unaufschiebbare Tätigkeit steht entgegen. Steht Ihnen eine Ruhepause nach § 32 zu?
**Antwort:** Nein. Die halbe Stunde gebührt erst, wenn die Tagesdienstzeit sechs Stunden übersteigt. -/
theorem frage_sbg_pause : SbgGVBG.Mehrdienst.pauseMinuten ⟨2027, 3, 1⟩ (SbgGVBG.Mehrdienst.anwendbar false false .nein) 360 = some 0 := by decide +kernel

/-- **Frage:** Sie arbeiten bei einer Salzburger Gemeinde. Ihr uneheliches Kind lebt nicht bei Ihnen, Sie zahlen monatlich
30 Euro Unterhalt, das Gehalt V/2 sei 3.000 Euro. Familienbeihilfe wird bezogen, und niemand geht
Ihnen nach der Reihung des § 74 Abs 6 vor. Gebührt die Kinderzulage?
**Antwort:** Ja. Der Unterhaltsbeitrag ist mindestens so hoch wie die Kinderzulage von 1 % (§ 74 Abs 1 und 5). -/
theorem frage_sbg_kinderzulage_unterhalt :
    SbgGVBG.Zulagen.gebuehrt ⟨2027, 3, 1⟩ ⟨.unehelich, true, false, false, 3000⟩ 300000 .nein .ja = some .ja := by decide +kernel

/-- **Frage:** Sie melden bei Ihrer Salzburger Gemeinde eine Geburt vom 8. März 2027 erst am 9. April 2027, obwohl Sie davon
gleich wussten. War das rechtzeitig?
**Antwort:** Nein. Die Frist ist ein Monat (§ 74 Abs 8); die Zulage gebührt dann erst ab dem 1. Mai 2027 (Abs 9). -/
theorem frage_sbg_meldung_spaet :
    SbgGVBG.Zulagen.meldungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 9⟩ = some .nein
      ∧ SbgGVBG.Zulagen.beginnBeiVerspaetung ⟨2027, 4, 9⟩ = ⟨2027, 5, 1⟩ := by decide +kernel

/-- **Frage:** Ihr Dienstverhältnis zu einer Salzburger Gemeinde ist befristet. Können Sie einen Gehaltsvorschuss bekommen?
**Antwort:** Nein. Die Vorschüsse des § 108 Abs 1 bis 3 gelten nicht für befristete Dienstverhältnisse (Abs 4). -/
theorem frage_sbg_vorschuss_befristet :
    SbgGVBG.Zulagen.vorschussZulaessig ⟨2027, 3, 1⟩ true true .ja 100000 300000 = some .nein := by decide +kernel

/-- **Frage:** Sie bewohnen eine Naturalwohnung Ihrer Salzburger Gemeinde und kündigen Ihr Dienstverhältnis, eine ASVG-Pension
folgt daraus nicht. Muss die Gemeinde Ihnen die Wohnung entziehen?
**Antwort:** Ja (§ 109 Abs 4). -/
theorem frage_sbg_wohnung_ende :
    SbgGVBG.Wohnung.entziehung ⟨2027, 3, 1⟩ .natural ⟨true, false, false, .nein, .nein, false, .nein⟩ = some .muss := by
  decide +kernel

/-- **Frage:** Die Gemeinde hat Ihnen die Dienstwohnung entzogen, ortsüblich sind drei Monate. Sie finden trotz Suche keine andere
Wohnung und machen das glaubhaft. Kann die Frist auf zwölf Monate verlängert werden?
**Antwort:** Ja. Verlängerungen sind bis auf insgesamt ein Jahr zulässig (§ 109 Abs 6). -/
theorem frage_sbg_raeumung : SbgGVBG.Wohnung.raeumungsfristZulaessig 3 12 .nein .ja = .ja := by decide

/-- **Frage:** Der Verbraucherpreisindex ist seit der letzten Bemessung um genau 10 % gestiegen. Muss die Grundvergütung Ihrer
gemeindeeigenen Naturalwohnung in Salzburg erhöht werden?
**Antwort:** Nein. Änderungen zählen erst, wenn sie 10 % übersteigen (§ 110 Abs 4). -/
theorem frage_sbg_index : SbgGVBG.Wohnung.indexZuBeruecksichtigen false 60000 100 110 = .nein := by decide

/-- **Frage:** Der Verbraucherpreisindex ist seit der letzten Bemessung um 11 % gesunken. Sinkt dann die Grundvergütung Ihrer
gemeindeeigenen Wohnung?
**Antwort:** Offen. Das Gesetz sagt nur, die Grundvergütung erhöht sich (§ 110 Abs 4). -/
theorem frage_sbg_index_sinkt : SbgGVBG.Wohnung.indexZuBeruecksichtigen false 60000 100 89 = .offen := by decide

end AustrianLawLean.Fragen.GemeindedienstSbgPflichten
