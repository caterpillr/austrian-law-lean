import AustrianLawLean.TirVAG.Begriffe
import AustrianLawLean.TirVAG.Pflichten
import AustrianLawLean.TirVAG.Veranstalter
import AustrianLawLean.TirVAG.Vollzug
import AustrianLawLean.VbgVAG.Verfahren

/-!
# Fragen: Veranstaltungen in Tirol und Vorarlberg (Einstellung, Überwachung, Sicherheit)

Beispielfragen an die Module `TirVAG.Begriffe`, `TirVAG.Pflichten`, `TirVAG.Vollzug` und `VbgVAG.Verfahren`. Sie gelten im Modell
für das Jahr 2027; Wertungen (etwa die Gefahr oder die Eignung) sind je Frage vorgegeben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VeranstaltungTirolVbgVollzug

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung
open Wertung (ja nein offen)

/-- Der Tag der Beispiele. -/
def tag : Datum := { jahr := 2027, monat := 7, tag := 10 }

/-- **Frage:** Unser Verein veranstaltet in Tirol ein Fest nur für seine Mitglieder; wer neu ist, wird nur Mitglied, um dabei zu
sein. Ist das eine öffentliche Veranstaltung?
    **Antwort:** Ja. § 2 Abs 2 Satz 2 des Tiroler Veranstaltungsgesetzes erklärt genau das für öffentlich, auch wenn sonst niemand
Zutritt hat. -/
theorem frage_vereinsfest_oeffentlich :
    TirVAG.Begriffe.oeffentlich tag
      { nichtPersoenlichGeladene := false, entgelt := false, vorteil := false, mitgliedschaftNurZurTeilnahme := true } =
      some true := by
  decide +kernel

/-- **Frage:** Ich veranstalte in Tirol ein Konzert und bin nicht selbst da. Genügt eine Aufsichtsperson, die volljährig, verlässlich
und mit dem Betrieb vertraut, aber körperlich nicht geeignet ist?
    **Antwort:** Nein. Sie muss nach § 16 Abs 1 auch entscheidungsfähig sowie körperlich und geistig geeignet sein. -/
theorem frage_aufsichtsperson :
    TirVAG.Veranstalter.aufsichtErfuellt ⟨2027, 7, 10⟩ false true true .ja .nein .ja .ja = some .nein := by
  decide +kernel

/-- **Frage:** Darf ich bei einem Konzert in Tirol auf einem Platz im Freien die Gesichtsmaske aufsetzen, um nicht erkannt zu werden?
    **Antwort:** Nein. Wer bei einer Veranstaltung das Gesicht verhüllt, um nicht wiedererkannt zu werden, verstößt gegen das Gesetz
(§ 17 Abs 2). Das gilt, wenn die Verhüllung mit der Veranstaltung zusammenhängt. -/
theorem frage_vermummung :
    TirVAG.Pflichten.vermummungVerboten tag true .ja .ja = some .ja := by
  decide +kernel

/-- **Frage:** Die Organe verlangen in Tirol Einsicht in die Unterlagen über meine Veranstaltung (§ 10 Abs 4 lit b). Muss ich sie
zeigen, wenn ich mich damit selbst der Strafverfolgung aussetzen würde?
    **Antwort:** Nein, wenn Sie glaubhaft machen, dass Sie sich sonst selbst der Verfolgung aussetzen (§ 10 Abs 4). Den Zutritt und
die Maßnahmen der Organe müssen Sie trotzdem dulden. -/
theorem frage_selbstbelastung :
    TirVAG.Pflichten.pflichtNach10 tag .einsicht .ja .ja = some .nein ∧
      TirVAG.Pflichten.pflichtNach10 tag .dulden .ja .ja = some .ja := by
  decide +kernel

/-- **Frage:** Eine angemeldete Veranstaltung in Tirol läuft anders als angemeldet. Muss die Behörde sie einstellen?
    **Antwort:** Ja. Die Überwachungsbehörde hat sie sofort einzustellen (§ 26 Abs 1 lit b). -/
theorem frage_abweichung_einstellen :
    TirVAG.Vollzug.mussEinstellen tag ⟨false, true, false, false, false⟩ = some true := by
  decide +kernel

/-- **Frage:** Muss ich eine anmeldepflichtige Veranstaltung in Tirol, die sich über mehrere Bezirke erstreckt, bei der
Bezirkshauptmannschaft anmelden?
    **Antwort:** Nein, bei der Landesregierung (§ 4 Abs 1 mit § 25 Abs 1 lit c). Das betrifft nur die Anmeldung: Bei der Überwachung
kann die Bezirkshauptmannschaft zuständig sein, etwa für die Verbote nach § 19 Abs 1 (§ 25 Abs 2 lit c). -/
theorem frage_mehrere_bezirke :
    TirVAG.Vollzug.behoerde tag ⟨false, true, true⟩ = some .landesregierung ∧
      TirVAG.Vollzug.ueberwachung tag ⟨false, true, true⟩ .verbot = some .bezirkshauptmannschaft := by
  decide +kernel

/-- **Frage:** Ich betreibe in Tirol Pferdekutschen. Erfüllt eine Person ohne Führerschein für Pkw die
Voraussetzungen als Kutscherin, wenn sie vor Dezember 2003 schon 200 Tage im Fahrdienst war?
    **Antwort:** Ja. Wer mehr als 180 Tage vor dem Inkrafttreten im Fahrdienst war, braucht den Führerschein nicht (§ 33 Abs 8).
Volljährig, entscheidungsfähig und mit Pferden vertraut muss die Person trotzdem sein. -/
theorem frage_altfahrer :
    TirVAG.Begriffe.fahrdienstVoraussetzungen tag true
      { volljaehrig := true, entscheidungsfaehig := .ja, lenkberechtigungPkw := false, mitPferdenVertraut := .ja,
        tageVorInkrafttreten := 200 } = some .ja := by
  decide +kernel

/-- **Frage:** Ist in Vorarlberg eine Veranstaltung öffentlich, zu der nur Geladene kommen, mit der ich aber Geld verdienen will?
    **Antwort:** Ja. Eine Erwerbsabsicht macht sie jedenfalls öffentlich (§ 1 Abs 2 Satz 2 des Veranstaltungsgesetzes). -/
theorem frage_vbg_erwerbsabsicht :
    VbgVAG.Verfahren.oeffentlich tag false false true = some true := by
  decide +kernel

/-- **Frage:** Die Bezirkshauptmannschaft hat in Vorarlberg von mir 1 000 Euro Sicherheit verlangt; die Wiederherstellung kostet 400
Euro. Werden mehr als 400 Euro davon verwendet?
    **Antwort:** Nein. Verwendet wird nur, was nötig ist, um die Auflagen zur Wiederherstellung zu erfüllen (§ 6 Abs 2). Den Rest
bekommen Sie zurück, sobald der Zweck weggefallen ist. -/
theorem frage_vbg_sicherheit :
    VbgVAG.Verfahren.verwendungCent tag 100000 40000 = some 40000 := by
  decide +kernel

/-- **Frage:** Bekomme ich in Vorarlberg eine Bewilligung, sobald ich verlässlich bin und die Gefahren vermieden werden?
    **Antwort:** Offen. § 5 Abs 3 und 4 nennen nur Bedingungen, ohne die nicht bewilligt werden darf; dass beide reichen, sagen sie
nicht. -/
theorem frage_vbg_bewilligung_offen :
    VbgVAG.Verfahren.bewilligung tag .ja .ja = some .offen := by
  decide +kernel

/-- **Frage:** Eine nach dem früheren Lichtspielgesetz erteilte Bewilligung für Wandervorführungen in Vorarlberg: brauche ich dafür
eine neue Bewilligung?
    **Antwort:** Nein. Sie gilt als entsprechende Bewilligung nach dem Veranstaltungsgesetz (§ 15 Abs 5). -/
theorem frage_vbg_alte_lichtspielbewilligung :
    VbgVAG.Verfahren.altesRecht tag false true = some true := by
  decide +kernel

end AustrianLawLean.Fragen.VeranstaltungTirolVbgVollzug
