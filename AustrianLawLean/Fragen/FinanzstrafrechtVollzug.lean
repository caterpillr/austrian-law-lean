import AustrianLawLean.FinStrG.Entschaedigung
import AustrianLawLean.FinStrG.Jugendverfahren
import AustrianLawLean.FinStrG.Kosten
import AustrianLawLean.FinStrG.Strafvollzug
import AustrianLawLean.FinStrG.Tilgung

/-!
# Fragen: Finanzstrafrecht, Vollzug, Kosten, Tilgung und Entschädigung

Beispielfragen zu §§ 171 bis 194e FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`) und nur für Strafen der Finanzstrafbehörden, nicht für Urteile der Strafgerichte. Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtVollzug

open AustrianLawLean.Grundlagen (Datum)
open FinStrG

/-- **Frage:** Mein Straferkenntnis der Finanzstrafbehörde über 6 000 Euro wurde am 24. November 2026 rechtskräftig. Bis wann muss ich zahlen, und was kommt dazu?
    **Antwort:** Fällig ist die Strafe am Montag, 28. Dezember 2026: Der Monat endet am 24. Dezember, und der zählt wie die Feiertage danach nicht (§ 171 Finanzstrafgesetz). Dazu kommt ein Kostenbeitrag von 10 Prozent der Strafe, höchstens 500 Euro, hier also 500 Euro. Hat das Verfahren mehr gekostet, etwa für einen Gutachter, zahlen Sie auch, was über
    diese 500 Euro hinausgeht; einen notwendigen Dolmetscher zahlen Sie nicht. Können Sie nicht auf einmal zahlen, beantragen Sie vor dem Fälligkeitstag Raten oder eine Stundung (§ 212 Bundesabgabenordnung). Belegen Sie, warum die sofortige Zahlung eine besondere Härte wäre; zu kleine Raten werden abgelehnt. Für die Stundung können Zinsen anfallen, für verspätete Zahlung Zuschläge. -/
theorem frage_strafe_zahlen :
    Geldstrafenvollzug.faelligAm AVG.Fristen.kalender2026 ⟨2026, 11, 24⟩ = ⟨2026, 12, 28⟩ ∧ Kosten.pauschale ⟨2026, 11, 24⟩ 600000 0 = some 50000 ∧ Kosten.pauschale ⟨2026, 11, 24⟩ 300000 0 = some 30000 ∧ Kosten.zuErsetzendeAuslagen 80000 50000 = 30000 ∧ Kosten.zuErsetzendeAuslagen 40000 50000 = 0 ∧
    Kosten.Auslage.ersatzfaehig (.dolmetscher 20000 true) = 0 := by
  decide +kernel

/-- **Frage:** Ich kann meine Finanzstrafe von 5 000 Euro nicht zahlen. Am 1. Dezember 2026 kam die Aufforderung, 20 Tage Ersatzfreiheitsstrafe anzutreten. Muss ich ins Gefängnis?
    **Antwort:** Nicht unbedingt. Sie können stattdessen gemeinnützig arbeiten, vier Stunden je Tag, hier 80 Stunden (§ 179 Finanzstrafgesetz, § 3a Strafvollzugsgesetz). Teilen Sie das der Finanzstrafbehörde innerhalb der Frist für den Antritt mit. Diese beträgt einen Monat ab Zustellung; ob sie sich wegen der Feiertage verlängert, ist unklar. Schreiben Sie daher bis 31. Dezember 2026.
    Ab Ihrer Mitteilung haben Sie einen Monat Zeit, sich mit einer geeigneten Einrichtung zu einigen und das der Behörde zu melden; bei der Suche hilft auf Ihr Ersuchen eine Vermittlungsstelle. Gelingt das nicht, läuft die Frist für den Antritt weiter. Jede Zahlung verkürzt die Haft: Zahlen Sie 1 250 Euro, bleiben 15 Tage. Sind Sie so krank, dass Haft nicht möglich ist, oder schwanger,
    muss die Behörde aufschieben; gefährdet die Haft Ihren Arbeitsplatz oder den Unterhalt der Familie, kann sie es auf Antrag. Lehnt sie ab, können Sie binnen eines Monats Beschwerde an das Bundesfinanzgericht erheben. Der Antrag allein stoppt den Vollzug nicht. -/
theorem frage_ersatzhaft_abwenden :
    let e := Strafvollzug.musterErsatz
    let g : Strafvollzug.Gruende := ⟨.ja, .nein, .nein, .nein⟩
    StVG.Strafzeit.gemeinnuetzigeStunden 20 = 80 ∧ Strafvollzug.nochZuVollziehen { e with leistungsstunden := 80 } = 0 ∧ Strafvollzug.nochZuVollziehen { e with bezahltCent := 125000 } = 15 * 24 ∧
    Strafvollzug.leistungsstand true ⟨2026, 12, 1⟩ ⟨2026, 12, 30⟩ none ⟨2026, 12, 30⟩ = .einvernehmenBis ⟨2027, 1, 30⟩ ∧ Strafvollzug.antrittBis ⟨2026, 12, 1⟩ = ⟨2027, 1, 1⟩ ∧ Strafvollzug.aufschubAufAntrag true g = .ermessen ∧ Strafvollzug.aufschubAufAntrag false g = .keinAntrag ∧ Strafvollzug.aufschiebendeWirkung false .ja .nein = .nein := by
  decide +kernel

/-- **Frage:** Ich habe gegen die Entscheidung des Bundesfinanzgerichts Revision an den Verwaltungsgerichtshof erhoben. Kann ich trotzdem zum Antritt der Ersatzfreiheitsstrafe geholt werden?
    **Antwort:** Solange der Gerichtshof nicht entschieden hat, nein, außer es besteht Fluchtgefahr (§ 175 Abs 6 Finanzstrafgesetz). Wer in geordneten Verhältnissen lebt und einen festen Wohnsitz in Österreich hat, gilt nicht als fluchtgefährdet, solange er keine Flucht vorbereitet. Das schützt nur vor der Haft: Die Geldstrafe selbst kann weiter eingetrieben werden, außer Ihre
    Revision bekommt auf Antrag aufschiebende Wirkung. Darüber entscheidet bis zur Vorlage der Revision das Bundesfinanzgericht, danach der Verwaltungsgerichtshof (§ 30 Verwaltungsgerichtshofgesetz). Weisen Sie die Finanzstrafbehörde auf die Revision hin. -/
theorem frage_haft_trotz_revision :
    let l := { Strafvollzug.musterLage with hoechstgericht := true, heute := ⟨2026, 12, 29⟩ }
    let s := Strafvollzug.schritt
    s l = .zuwarten ∧ s { l with hoechstgericht := false } = .vorfuehren ∧ s { l with gruende := { l.gruende with flucht := .ja } } = .vorfuehren ∧ s { l with gruende := { l.gruende with flucht := .ja, geordnetMitWohnsitz := true } } = .zuwarten := by
  decide +kernel

/-- **Frage:** Mein Vater ist gestorben. Er hatte noch 3 000 Euro aus einer rechtskräftigen Finanzstrafe offen. Müssen wir Erben das zahlen?
    **Antwort:** Nein. Geldstrafen, Wertersätze und Verfahrenskosten gehen nicht auf die Erben über (§ 173 Finanzstrafgesetz). War das Verfahren noch nicht rechtskräftig abgeschlossen, ist es einzustellen. Teilen Sie der Finanzstrafbehörde den Todesfall mit. Anders ist es bei den Steuern, die Ihr Vater schuldig geblieben ist: Dafür sieht das Finanzstrafgesetz keine Ausnahme vor,
    sie gehören zu den Schulden des Nachlasses. Klären Sie das im Verlassenschaftsverfahren, bevor Sie eine Erbantrittserklärung abgeben. -/
theorem frage_strafe_geerbt :
    let t : Datum := ⟨2026, 12, 10⟩
    Geldstrafenvollzug.todesfolge t (some ⟨2026, 10, 5⟩) .geldstrafe = .nichtAufErben ∧ Geldstrafenvollzug.todesfolge t (some ⟨2026, 10, 5⟩) .kosten = .nichtAufErben ∧ Geldstrafenvollzug.todesfolge t none .geldstrafe = .einstellung := by
  decide

/-- **Frage:** Ich habe 2021 eine Strafe wegen Abgabenhinterziehung bekommen und am 10. Dezember 2021 bezahlt. Wann ist sie getilgt?
    **Antwort:** Mit Ablauf des 10. Dezember 2026, also fünf Jahre nach der Zahlung (§ 186 Finanzstrafgesetz). Bei einer Finanzordnungswidrigkeit wären es drei Jahre. Das gilt aber nur, wenn bis dahin keine neue Finanzstrafe rechtskräftig wurde: Dann werden alle erst gemeinsam getilgt, wenn die letzte Frist abläuft. Nach der Tilgung müssen Sie die Strafe
    auch vor Gericht und Behörden nicht mehr angeben, und sie darf Ihnen bei einer neuen Strafe nicht angelastet werden. Aus dem Finanzstrafregister wird sie spätestens zwei Jahre danach gelöscht. Solange eine Strafe nicht bezahlt, verbüßt oder nachgesehen ist, beginnt die Frist erst, wenn die Vollstreckung verjährt. Auf begründeten Antrag erfahren Sie, was über Sie im Register steht.
    Für Urteile der Strafgerichte gelten andere Fristen. -/
theorem frage_finanzstrafe_getilgt :
    let a : Tilgung.Bestrafung := ⟨false, ⟨2021, 6, 1⟩, some ⟨2021, 12, 10⟩⟩
    let neu : Tilgung.Bestrafung := ⟨true, ⟨2025, 3, 3⟩, some ⟨2025, 4, 1⟩⟩
    Tilgung.tilgungsenden [a] = some [some ⟨2026, 12, 10⟩] ∧ Tilgung.getilgt (some ⟨2026, 12, 10⟩) ⟨2026, 12, 24⟩ = .ja ∧ Tilgung.tilgungsenden [a, neu] = some [some ⟨2028, 4, 1⟩, some ⟨2028, 4, 1⟩] ∧ Tilgung.tilgungsenden [{ a with erledigt := none }] = some [none] ∧
    Tilgung.loeschung false none (some ⟨2026, 12, 10⟩) none = .spaetestens ⟨2028, 12, 10⟩ := by
  decide +kernel

/-- **Frage:** Kann ich um Gnade ansuchen, weil ich die Finanzstrafe nicht zahlen kann?
    **Antwort:** Ansuchen können Sie immer, und zwar beim Bundesministerium für Finanzen (§ 187 Finanzstrafgesetz). Geldnot allein genügt nach der Rechtsprechung aber nicht. Nennen und belegen Sie Umstände, die die Tat oder Ihre Lage milder erscheinen lassen. Selbst dann entscheidet das Ministerium nach Ermessen; ein Recht auf Nachsicht gibt es nicht. Hat das Bundesfinanzgericht oder der
    Verwaltungsgerichtshof die Strafe verhängt, entscheidet der Bundespräsident; einbringen müssen Sie das Ansuchen trotzdem beim Ministerium. Hat das Gericht nur Ihre Beschwerde gegen die Strafe der Finanzstrafbehörde abgewiesen, ist unklar, wer von beiden entscheidet. Unabhängig davon können Sie Raten beantragen oder statt der Ersatzfreiheitsstrafe gemeinnützig arbeiten. -/
theorem frage_gnadenansuchen :
    Tilgung.gnadenantwort true true .nein = .abzuweisen ∧ Tilgung.gnadenantwort true false .ja = .ermessen ∧ Tilgung.gnadentraeger ⟨2026, 12, 24⟩ .finanzstrafbehoerde = some .finanzministerium ∧ Tilgung.gnadentraeger ⟨2026, 12, 24⟩ .bundesfinanzgericht = some .bundespraesident ∧ Tilgung.gnadentraeger ⟨2026, 12, 24⟩ .behoerdeVomGerichtBestaetigt = some .offen := by
  decide

/-- **Frage:** Ich war 2022 zehn Tage in Untersuchungshaft der Finanzstrafbehörde, am 10. März 2023 wurde das Verfahren eingestellt. Bekomme ich etwas dafür?
    **Antwort:** Grundsätzlich ja: Der Bund muss Ihnen den Schaden und eine angemessene Entschädigung für die Haft zahlen (§ 188 Finanzstrafgesetz). Einen festen Betrag je Tag nennt das Gesetz nicht. Nichts bekommen Sie, wenn Sie den Verdacht absichtlich herbeigeführt haben oder nur wegen Zurechnungsunfähigkeit nicht bestraft wurden, und für Hafttage, die auf eine andere Strafe angerechnet wurden; weniger oder nichts kann es werden, wenn Sie an der Haft mitschuldig sind oder voller Ersatz nach den Gründen der Haft
    und der Einstellung unangemessen wäre. Es eilt: Der Anspruch verjährt mit Ablauf des 31. Dezember 2026. Vor der Klage müssen Sie den Bund schriftlich auffordern, zu Handen der Finanzprokuratur, und dieser hat sechs Monate Zeit für die Antwort. Ob die Aufforderung die Verjährung aufhält, sagt das Finanzstrafgesetz nicht. Gehen Sie deshalb noch vor Jahresende zu einem Rechtsanwalt; er kann die Finanzprokuratur auch ersuchen, auf den Einwand der Verjährung zu verzichten, sie muss das aber nicht tun;
    wenn Sie ihn nicht zahlen können, ist Ihnen für das Aufforderungsverfahren nach den Regeln der Verfahrenshilfe einer beizugeben. Zuständig dafür und für die Klage ist das Landesgericht, in dessen Sprengel Sie in Haft genommen wurden. -/
theorem frage_haft_entschaedigung :
    let t : Datum := ⟨2026, 12, 24⟩
    let f : Entschaedigung.Fall := .haftUndEinstellung false
    let u := Entschaedigung.musterUmstaende
    Entschaedigung.pruefe t f u = some .ungekuerzt ∧ Entschaedigung.pruefe t f { u with verdachtVorsaetzlich := .ja } = some .ausgeschlossen ∧ Entschaedigung.pruefe t f { u with mitverschulden := .ja } = some .minderbar ∧ Entschaedigung.pruefe t f { u with unangemessenMitVerdacht := .ja } = some .minderbar ∧ Entschaedigung.verjaehrungsende ⟨2023, 3, 10⟩ = ⟨2026, 12, 31⟩ ∧
    Entschaedigung.klageMoeglich ⟨none, none, false⟩ t = .nein ∧ Entschaedigung.verjaehrt ⟨2023, 3, 10⟩ ⟨2027, 1, 4⟩ true = .offen := by
  decide +kernel

/-- **Frage:** Meine Tochter ist 16 und wird von der Finanzstrafbehörde wegen Schmuggels als Beschuldigte vernommen. Darf ich dabei sein, und bekommt sie einen Verteidiger?
    **Antwort:** Ja, Sie dürfen sie als gesetzlicher Vertreter in jeder Lage des Verfahrens begleiten (§ 182 Finanzstrafgesetz). Einen Verteidiger muss ihr die Behörde vor der Vernehmung von sich aus und kostenlos beigeben, soweit das nach der Schwere des Falls nötig ist, besonders wenn die Eltern nicht erreichbar oder selbst beteiligt sind oder sich keinen leisten können
    (§ 180). Verlangen Sie das ausdrücklich. Ist weder ein Verteidiger noch ein Elternteil dabei, muss die Vernehmung grundsätzlich mit Ton und Bild aufgenommen werden; nach den Erläuterungen zum Gesetz auch dann, wenn nur einer von beiden fehlt. Festnehmen oder in Untersuchungshaft nehmen darf die Finanzstrafbehörde Jugendliche nicht (§ 181). Einspruch und Beschwerde können Sie zu ihren Gunsten auch gegen ihren Willen erheben, aber nur in ihrer Frist; verzichten kann sie
    nicht ohne Ihre Unterschrift oder die des beigegebenen Verteidigers. -/
theorem frage_jugendliche_vernehmung :
    let t : Datum := ⟨2026, 12, 24⟩
    let l := Jugendverfahren.musterLage
    Jugendverfahren.darfFuerJugendlichenHandeln t .gesetzlicherVertreter = some .ja ∧ Jugendverfahren.verteidigerVonAmtsWegen t { l with erforderlich := .ja } = some .ja ∧ Jugendverfahren.verteidigerVonAmtsWegen t { l with vertreterAusserstande := .ja } = some .offen ∧ Jugendverfahren.dokumentation t false false .nein .nein .nein = some .aufnahme ∧ Jugendverfahren.dokumentation t false true .nein .nein .nein = some .offen ∧
    Untersuchungshaft.freiheitsentzugMoeglich t { Untersuchungshaft.musterVerdacht with jugendlich := true } = false ∧ Jugendverfahren.verzichtMitunterfertigt ⟨false, false, true⟩ = false ∧ Jugendverfahren.verzichtMitunterfertigt ⟨true, false, false⟩ = true := by
  decide

end AustrianLawLean.Fragen.FinanzstrafrechtVollzug
