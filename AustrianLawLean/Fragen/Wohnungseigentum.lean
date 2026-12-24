import AustrianLawLean.WEG.Begruendung
import AustrianLawLean.WEG.Partnerschaft
import AustrianLawLean.WEG.Aenderung
import AustrianLawLean.WEG.Verwaltung
import AustrianLawLean.WEG.Minderheit
import AustrianLawLean.WEG.Ausschluss
import AustrianLawLean.WrBO.KurzfristigeVermietung

/-!
# Fragen: Wohnungseigentum

Beispielfragen an die Module von AP 8 (Wohnungseigentum vertiefen). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wohnungseigentum

/-! ## Kosten und Rücklage der Eigentümergemeinschaft -/

open WEG.Verwaltung in
/-- **Frage:** In unserem Haus mit zwei Wohnungen kostet die Liegenschaft 1000 Euro im Monat. Meine
    Wohnung hat 50 der 100 Quadratmeter, aber nur 40 der 100 Nutzwertpunkte. Muss ich die Hälfte, also 500
    Euro, zahlen?
    **Antwort:** Nein. Mangels einer Vereinbarung aller Wohnungseigentümer, eines Verbrauchsbeschlusses
    oder eines weiterbestehenden Altmietverhältnisses werden die Aufwendungen nach dem Verhältnis der
    Miteigentumsanteile getragen (§ 32 Abs 1 WEG), und die richten sich nach dem Nutzwert (§ 2 Abs 9), nicht
    nach der Fläche. Sie zahlen 400 Euro. -/
theorem betriebskosten_nach_nutzwert :
    schluessel .uebrige .gesetzlich false = .miteigentumsanteile ∧
    ABGB.Miteigentum.verteile 100000 [40, 60] = [40000, 60000] ∧
    ABGB.Miteigentum.verteile 100000 [40, 60] ≠ [50000, 50000] := by decide

open WEG.Beschluss WEG.Verwaltung in
/-- **Frage:** Unser Haus hat 1000 Quadratmeter Nutzfläche. Die Mehrheit der Eigentümer (60 von 100
    Anteilen, die übrigen 40 dagegen) will, dass künftig 1200 Euro im Monat in die Rücklage fließen. Ist
    das beschlossen und zulässig, obwohl das Gesetz 2026 und 2027 nur 1,12 Euro je Quadratmeter, also 1120 Euro, verlangt?
    **Antwort:** Ja. Die Bildung der Rücklage ist Sache der Mehrheit (§ 28 Abs 1 Z 2 WEG), und der
    gesetzliche Betrag (seit der Anpassung nach § 31 Abs 5 für 2026 und 2027 1,12 Euro je Quadratmeter
    nach der Veröffentlichung der Wirtschaftskammer) ist nur eine Untergrenze (§ 31 Abs 1 Satz 3), keine Obergrenze. Wer überstimmt ist,
    kann beim Gericht eine Minderung beantragen (§ 30 Abs 1 Z 2); ob 1200 Euro angemessen sind, sagt das
    Modell nicht. -/
theorem hoehere_ruecklage :
    beschlossen 100 60 40 = true ∧
    ruecklageBefund 120000 100000 112 false = .mindestbetragErreicht ∧
    ruecklageBefund 80000 100000 112 false = .unterMindestbetrag := by decide

/-! ## Ladestation und Umbau auf dem Stellplatz -/

open WEG.Aenderung in
/-- **Frage:** Ich will auf meinem Tiefgaragenplatz eine Wallbox zum Langsamladen einbauen. Allen anderen
    Wohnungseigentümern ist am 10. Jänner 2027 meine übersandte Verständigung zugegangen, die den Einbau
    klar beschreibt und auf die Folgen eines unterbliebenen Widerspruchs hinweist. Niemand hat
    widersprochen; heute ist der 11. März 2027. Gilt die Zustimmung aller als erteilt?
    **Antwort:** Ja. Für die Anbringung einer Vorrichtung zum Langsamladen gilt die Zustimmung als erteilt,
    wenn der Wohnungseigentümer ordnungsgemäß verständigt wurde und nicht binnen zwei Monaten nach Zugang
    widerspricht (§ 16 Abs 5 WEG); die zwei Monate laufen ab dem Zugang, nicht ab der Absendung. (Die
    Wertung `beschreibungKlar` ist hier entsprechend der Frage als `ja` angenommen; bleibt sie `offen`,
    liefert das Modell `verstaendigungOffen`.) Eine wesentliche und dauernde Beeinträchtigung seines
    Objekts muss allerdings auch ein Schweigender nicht dulden. -/
theorem wallbox_ohne_widerspruch :
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩, beschreibungKlar := .ja } none ⟨2027, 3, 11⟩
      = .zustimmungFingiert ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩ } none ⟨2027, 3, 11⟩
      = .verstaendigungOffen := by
  decide

open WEG.Aenderung in
/-- **Frage:** Ich habe im Stiegenhaus einen Aushang gemacht, dass ich eine Wallbox zum Langsamladen
    einbauen will. Zwei Monate lang hat niemand etwas gesagt. Gilt die Zustimmung der anderen Eigentümer
    damit als erteilt?
    **Antwort:** Nein. Die Zustimmungsfiktion setzt voraus, dass jeder Wohnungseigentümer durch
    Übersendung (an seine Anschrift oder bekannt gegebene Zustellanschrift) verständigt wurde (§ 16 Abs 5
    WEG mit § 24 Abs 5); ein Aushang genügt nicht. Ohne ordnungsgemäße Verständigung beginnt die Frist
    nicht. -/
theorem wallbox_nur_aushang :
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩, uebersandt := false } none ⟨2027, 6, 1⟩
      = .verstaendigungMangelhaft := by decide

/-! ## Eigentümerpartnerschaft und Anfechtung -/

open WEG.Partnerschaft in
/-- **Frage:** Mein Mann und ich sind Eigentümerpartner unserer Wohnung, sie dient mir als dringend
    benötigte Wohnung, und wir haben ein Kind. Mein Mann stirbt, der Verkehrswert des ganzen Mindestanteils
    beträgt 300 000 Euro. Muss ich der Verlassenschaft 150 000 Euro für seinen Anteil zahlen?
    **Antwort:** Nein. Sein Anteil geht ohne Vereinbarung von Gesetzes wegen auf Sie über (§ 14 Abs 1 Z 1
    WEG). Als pflichtteilsberechtigte Ehefrau mit dringendem Wohnbedürfnis zahlen Sie nicht die Hälfte,
    sondern wegen des Kindes als weiterem Pflichtteilsberechtigten nur ein Viertel des Verkehrswerts, also
    75 000 Euro (§ 14 Abs 3). -/
theorem partner_stirbt :
    anteilKommtZu {} = .ueberlebender ∧
    uebernahmspreis 30000000 { mitWohnbeduerfnis with andererPflichtteilsberechtigter := true } = 7500000 ∧
    uebernahmspreis 30000000 {} = 15000000 := by decide

open WEG.Minderheit in
/-- **Frage:** Ein Beschluss unserer Eigentümergemeinschaft über den Umbau der Garage (außerordentliche
    Verwaltung) wurde am 31. Jänner 2027 im Haus angeschlagen, und ich wurde von der Beschlussfassung
    verständigt. Kann ich am 2. März 2027 noch beantragen, dass der Beschluss gerichtlich aufgehoben wird?
    **Antwort:** Ja, wenn Sie überstimmt wurden. Aufgehoben wird aber nur, wenn der Umbau Sie übermäßig
    beeinträchtigen würde oder die Kosten nicht aus der Rücklage gedeckt werden könnten (§ 29 Abs 2 WEG, mit den
    Ausnahmen der Abs 3 und 4). Für Formfehler und fehlende Mehrheit war am 1. März Schluss (§ 24 Abs 6 WEG; der
    28. Februar ist ein Sonntag). Die Frist nach § 29 endet am 30. April. Dass sich WEG-Fristen über freie Tage
    verschieben, hat noch kein Gericht eigens entschieden. Warten Sie nicht bis zum letzten Tag: Der Antrag muss
    vor Ablauf beim Gericht eingelangt sein. -/
theorem anfechtung_garagenumbau :
    anfechtungInFrist ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    anfechtungInFrist ⟨2027, 1, 31⟩ ⟨2027, 3, 2⟩ = .nein ∧
    aufhebungsantragRechtzeitig true ⟨2027, 1, 31⟩ ⟨2027, 3, 2⟩ = .ja ∧
    aufhebungsantragRechtzeitig true ⟨2027, 1, 31⟩ ⟨2027, 4, 30⟩ = .ja ∧
    aufhebungsantragRechtzeitig true ⟨2027, 1, 31⟩ ⟨2027, 5, 3⟩ = .nein := by decide +kernel

/-! ## Kurzzeitvermietung in Wien -/

open WrBO.KurzfristigeVermietung in
/-- **Frage:** Darf ich meine Eigentumswohnung in Wien über Airbnb vermieten?
    **Antwort:** Es gibt zwei Ebenen, und Sie brauchen beide. Im Haus: Vermietung an Touristen ändert
    grundsätzlich die Widmung der Wohnung (OGH 5 Ob 2/25t). Alle anderen Wohnungseigentümer müssen
    zustimmen, etwa durch eine Klausel im Wohnungseigentumsvertrag. Verweigert jemand die Zustimmung, kann
    das Gericht sie unter Voraussetzungen ersetzen (§ 16 Abs 2, § 52 Abs 1 Z 2 WEG). Nach der Bauordnung für
    Wien: Ohne Bewilligung geht es nur bis 90 Tage im Jahr. Sie müssen dort wohnen bleiben, dürfen keine
    andere Wohnung in Wien so vermieten und müssen Ortstaxe zahlen (§ 119 Abs 2a lit b). In einer Wohnzone
    ist auch das offen. Mehr geht nur mit einer Ausnahmebewilligung, höchstens für fünf Jahre (§ 129
    Abs 1a). Dafür müssen alle Miteigentümer dem Vorhaben eigens schriftlich zustimmen; die Klausel im
    Vertrag genügt nicht (VwGH Ra 2025/05/0007). Es gibt sie nicht in Wohnzonen und auf bestimmten
    Kleingartenflächen, nicht bei Wohnbaufördermitteln für die Errichtung, und nur, wenn die Mehrzahl der
    Wohnungen weiter zum Wohnen dient und höchstens die Hälfte der Einheiten der Beherbergung. Wer schon
    vermietet, ist nicht geschützt: Die neue Bedingung gilt auch für ihn. Ab 2027 müssen Sie die Wohnung
    außerdem im Wiener Register für Kurzzeitvermietungen registrieren. -/
theorem airbnb_eigentumswohnung :
    erlaubnis beispiel = .ohneBewilligung ∧
    erlaubnis { beispiel with wohnzone := some true } = .nichtEntschieden ∧
    erlaubnis { beispiel with tageImJahr := some 91 } = .nurMitAusnahmebewilligung ∧
    erlaubnis { beispiel with tageImJahr := some 91, wohnzone := some true } = .ausnahmeNichtMoeglich ∧
    genuegtDemAntrag .nurImWohnungseigentumsvertrag = false := by decide

end AustrianLawLean.Fragen.Wohnungseigentum
