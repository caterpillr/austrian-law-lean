import AustrianLawLean.VbgSpielG.Geldspielapparat
import AustrianLawLean.VbgSpielG.Bewilligung
import AustrianLawLean.VbgSpielG.Strafen
import AustrianLawLean.VbgSpielG.Ausnahmen
import AustrianLawLean.VbgSpielG.Betrieb
import AustrianLawLean.GSpG.Strafen
import AustrianLawLean.OoeSpielV.Aggression

/-!
# Fragen: Spielapparate in Vorarlberg und Oberösterreich

Beispielfragen an die Module zum Vorarlberger Spielapparategesetz (`VbgSpielG/`) und zur Oberösterreichischen Verordnung über
aggressionsfördernde Spielapparate (`OoeSpielV/Aggression.lean`). Die Antworten gelten für die Fassungen vom 31. Dezember 2026 und
im Modell der Dateiköpfe. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Spielapparate

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.VbgSpielG.Geldspielapparat
open AustrianLawLean.VbgSpielG.Bewilligung
open AustrianLawLean.VbgSpielG.Strafen
open AustrianLawLean.OoeSpielV.Aggression
open AustrianLawLean.VbgSpielG.Ausnahmen
open AustrianLawLean.VbgSpielG.Betrieb

/-! ## Geldspielapparate in Vorarlberg -/

/-- **Frage:** Sie stellen in Vorarlberg in Ihrem Lokal einen Spielautomaten auf, der seiner Bauart nach zum Spielen um Geld dient,
und schreiben „Kein Gewinn“ darauf. Ist das erlaubt?
**Antwort:** Nein. Ein solches Gerät gilt auch mit diesem Hinweis als Geldspielapparat, und Geldspielapparate sind verboten
(§§ 1 und 4 Vorarlberger Spielapparategesetz). Entscheidet bei dem Spiel vor allem der Zufall, gilt für den Geldautomaten das
Glücksspielgesetz des Bundes: Es verbietet ihn ohne Konzession oder Bewilligung und bestraft ihn viel strenger (§§ 2 Abs 4,
52 Glücksspielgesetz). Ausgenommen sind Kegelbahnen und Billard im Gewerbe sowie kleine Warenausspielungen. -/
theorem frage_kein_gewinn_hinweis :
    verboten { beispielGeraet with bauartGeld := ja, hinweisGewinnAusgeschlossen := true } ⟨nein, nein⟩ = ja ∧
      AustrianLawLean.GSpG.Strafen.hoechststrafeEuro .z1 = 60000 := by
  decide

/-! ## Bewilligung in Vorarlberg -/

/-- **Frage:** Darf in Vorarlberg eine Bewilligung für Ihren Spielapparat länger als drei Jahre gelten?
**Antwort:** Ja, aber nur bei einer neuerlichen Bewilligung für denselben Apparat, und dann höchstens fünf Jahre. Die erste
Bewilligung gilt höchstens drei Jahre (§ 2 Abs 4 Vorarlberger Spielapparategesetz). -/
theorem frage_spielapparate_vbg_dauer :
    befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2029, 2, 28⟩ = ja ∧ befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = nein ∧
    befristungZulaessig true ⟨2026, 3, 1⟩ ⟨2031, 2, 28⟩ = ja ∧ befristungZulaessig true ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = nein := by
  decide

/-- **Frage:** Dürfen Sie in Vorarlberg in einem Lokal vier bewilligungspflichtige Spielapparate bewilligt bekommen?
**Antwort:** Nein. Je Betriebsstätte sind höchstens drei zulässig, und einer Person dürfen Spielapparate an höchstens zwei
Betriebsstätten bewilligt werden (§ 2 Abs 5 Vorarlberger Spielapparategesetz). Auch mit drei oder weniger gibt es keinen
Anspruch: Die Behörde prüft Person, Betriebsstätte und öffentliche Interessen, und Geldspielapparate bekommen keine
Bewilligung. -/
theorem frage_spielapparate_vbg_anzahl :
    erteilbar { beispielAntrag with bereitsAmStandort := 3 } = nein ∧ erteilbar { beispielAntrag with bereitsAmStandort := 2 } = offen ∧
      erteilbar { beispielAntrag with andereStandorte := 2 } = nein ∧ erteilbar beispielAntrag = offen := by
  decide

/-- **Frage:** Brauchen Sie in Vorarlberg eine Bewilligung, wenn Sie gegen Geld einen Tischfußballtisch oder eine Dartscheibe
aufstellen?
**Antwort:** Nein. Tischfußball, Pfeilwurfsportgeräte (Dart), Tischkegelbahnen und Tisch-Airhockey sind ausgenommen
(Verordnung LGBl. Nr. 58/2019), ebenso Musikautomaten und Geräte zur Unterhaltung von Kindern (§ 3 Vorarlberger
Spielapparategesetz). Um Geld oder andere Gewinne dürfen Sie damit trotzdem nicht spielen lassen. -/
theorem frage_tischfussball_ohne_bewilligung :
    bewilligungNoetig ⟨2026, 12, 31⟩ .tischfussball = nein ∧ bewilligungNoetig ⟨2026, 12, 31⟩ .pfeilwurf = nein ∧
      bewilligungNoetig ⟨2026, 12, 31⟩ .sonstiger = ja ∧
      verboten { beispielGeraet with vermoegenswert := true } ⟨nein, nein⟩ = ja := by
  decide

/-! ## Entfernte Apparate -/

/-- **Frage:** Die Bezirkshauptmannschaft hat Ihren Spielapparat entfernt und die Entfernung im Internet veröffentlicht. Sie
melden sich nicht. Was passiert?
**Antwort:** Nach Ablauf der veröffentlichten Frist gehören der Apparat und das Geld darin dem Land Vorarlberg. Die Frist dauert
mindestens einen Monat; melden Sie sich in dieser Zeit bei der Bezirkshauptmannschaft und weisen Sie Ihr Eigentum nach (§ 7 Abs 2
Vorarlberger Spielapparategesetz). Endet die Frist an einem freien Tag, melden Sie sich vorher. -/
theorem frage_entfernter_apparat :
    eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ .keine ⟨2026, 4, 3⟩ = ja ∧
      eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ (.am ⟨2026, 3, 30⟩ true) ⟨2026, 6, 1⟩ = nein ∧
      eigentumAnsLand ⟨2026, 4, 2⟩ ⟨2026, 5, 2⟩ .keine ⟨2026, 5, 4⟩ = offen := by
  decide +kernel

/-! ## Strafen in Vorarlberg -/

/-- **Frage:** Kann die Strafe in Vorarlberg mehr als 3.000 Euro betragen, wenn Sie einen bewilligungspflichtigen Spielapparat ohne
Bewilligung betreiben?
**Antwort:** Nein, nach diesem Gesetz höchstens 3.000 Euro; auch der Versuch ist strafbar, und der Apparat samt Geld kann
verfallen (§ 9 Vorarlberger Spielapparategesetz). Das gilt nicht für Geldautomaten, bei denen vor allem der Zufall entscheidet:
Dann droht nach dem Glücksspielgesetz des Bundes bis zu 60.000 Euro, bei bis zu drei Geräten für jedes mindestens 1.000 Euro, und
der Apparat verfällt (§ 52 Glücksspielgesetz). -/
theorem frage_spielapparate_vbg_strafe :
    strafeZulaessig ⟨2026, 3, 1⟩ 300000 = ja ∧ strafeZulaessig ⟨2026, 3, 1⟩ 300001 = nein ∧
      uebertretung { beispielTat with ueberlassen := false, verstoss := ja } = ja ∧
      strafeZulaessig ⟨2013, 12, 31⟩ 300000 = offen ∧
      uebertretung { beispielTat with ueberlassen := false, versuchtUeberlassen := true } = ja ∧
      AustrianLawLean.GSpG.Strafen.hoechststrafeEuro .z1 = 60000 ∧
      (AustrianLawLean.GSpG.Strafen.rahmenProGeraet 1 false).1 = 1000 := by
  decide

/-! ## Oberösterreich: aggressionsfördernde Spiele und Jugendschutz -/

/-- **Frage:** Ihr Kind ist 16. Darf es in Oberösterreich an einem Spielapparat ein Spiel benutzen, in dem es durch eigenes
Schießen auf Menschen oder durch Zerstören von Gebäuden Punkte macht?
**Antwort:** Nein, wenn das Spiel menschenverachtende Brutalität oder Gewalt verherrlicht: Dann darf es unter 18 weder
erwerben noch besitzen oder benutzen, und niemand darf es Ihrem Kind zugänglich machen (§ 9 Oö. Jugendschutzgesetz 2001). Ob
verherrlicht wird, ist im Einzelfall zu beurteilen; auch ein anderes Spiel kann jugendgefährdend sein. Jugendliche ab 14, die
dagegen verstoßen, begehen in der Regel eine Verwaltungsübertretung, jüngere Kinder sind nicht strafbar (§ 4 VStG); Erwachsene, die es zugänglich machen, riskieren bis zu 7.000 Euro. -/
theorem frage_oberoesterreich_spiel_jugend :
    jugendlichVerboten ⟨2026, 12, 31⟩ beispielKampf 16 = ja ∧ jugendlichVerboten ⟨2026, 12, 31⟩ beispielKampf 18 = nein ∧
      jugendlichVerboten ⟨2026, 12, 31⟩ { beispielKampf with erfolgVerletzungOderToetung := false, erfolgZerstoerungSachwerte := true } 16 = ja ∧
      aggressionsfoerdernd { beispielKampf with verherrlichung := offen } = offen ∧
      aggressionsfoerdernd { beispielKampf with aktiverEingriff := false } = nein ∧
      AustrianLawLean.OoeJSchG.Gefaehrdung.angebotVerboten ⟨2026, 12, 31⟩ ja 16 = ja ∧
      AustrianLawLean.OoeJSchG.Gefaehrdung.jugendlicherUebertretung ⟨2026, 12, 31⟩ ja 16 false false = ja ∧
      AustrianLawLean.OoeJSchG.Gefaehrdung.jugendlicherUebertretung ⟨2026, 12, 31⟩ ja 13 false false = nein ∧
      AustrianLawLean.OoeJSchG.Gefaehrdung.erwachsenerHoechststrafeCent = 700000 := by
  decide

end AustrianLawLean.Fragen.Spielapparate
