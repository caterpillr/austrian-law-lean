import AustrianLawLean.NOeBestG.Anlagen
import AustrianLawLean.NOeBestG.Gebuehren
import AustrianLawLean.NOeBestG.Grabstellen
import AustrianLawLean.NOeBestG.Ueberfuehrung

/-!
# Fragen: Todesfall, Obduktion, Überführung, Friedhöfe und Friedhofsgebühren in Niederösterreich

Beispielfragen an die Module `Totenbeschau`, `Ueberfuehrung`, `Anlagen`, `Grabstellen` und `Gebuehren` des NÖ
Bestattungsgesetzes 2007. Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Lesarten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungNoeRest

open AustrianLawLean.NOeBestG

/-- **Frage:** Ein Angehöriger stirbt in Niederösterreich im Krankenhaus. Müssen Sie den Todesfall selbst bei der Gemeinde
anzeigen?
**Antwort:** Nein. Todesfälle in Krankenanstalten sind von der Anzeigepflicht ausgenommen. -/
theorem frage_anzeige_krankenhaus :
    Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ true true = some false ∧
    Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ true false = some true := by decide

/-- **Frage:** Kann ein Kind in Niederösterreich eine Obduktion einfach am Telefon verlangen?
**Antwort:** Nein. Das Verlangen muss schriftlich sein. Schriftlich kann das Kind es stellen, wenn kein vorrangiger
Angehöriger da ist; sonst ist das offen. -/
theorem frage_obduktion_muendlich :
    Totenbeschau.obduktionZulaessig ⟨2026, 3, 1⟩ false false false (some (.kind, false)) (fun a => a = .kind) = some .nein ∧
    Totenbeschau.obduktionZulaessig ⟨2026, 3, 1⟩ false false false (some (.kind, true)) (fun a => a = .kind) = some .ja := by decide

/-- **Frage:** Darf eine verstorbene Person in Niederösterreich zu Hause aufgebahrt werden, ohne dass Sie die Gemeinde
vorher verständigen?
**Antwort:** Nein. Außerhalb einer Aufbahrungshalle oder Leichenkammer braucht es vorher eine Anzeige mit ärztlichem Gutachten. -/
theorem frage_hausaufbahrung :
    Ueberfuehrung.aufbahrung ⟨2026, 3, 1⟩ false false true .nein = some .ohneAnzeige ∧
    Ueberfuehrung.aufbahrung ⟨2026, 3, 1⟩ false true true .nein = some .zulaessig := by decide

/-- **Frage:** Dürfen Sie in Niederösterreich die Leiche eines Angehörigen selbst in eine andere Gemeinde fahren?
**Antwort:** Nein. Eine Leiche darf nur ein befugtes Bestattungsunternehmen überführen. In eine andere Gemeinde ist die
Überführung spätestens am selben Tag anzuzeigen. -/
theorem frage_selbst_ueberfuehren :
    Ueberfuehrung.ueberfuehrungDurch ⟨2026, 3, 1⟩ .leiche false = some .nein ∧
    Ueberfuehrung.anzeigepflichtig ⟨2026, 3, 1⟩ .leiche .sonst = some true := by decide

/-- **Frage:** Dürfen Sie in Niederösterreich auf Ihrem Grundstück ein einfaches Erdgrab anlegen und einen Angehörigen darin
beisetzen?
**Antwort:** Nein. Außerhalb eines Friedhofs geht das nur in einer von der Landesregierung bewilligten Gruft. Für eine Urne kann
die Gemeinde dagegen einen Ort außerhalb eines Friedhofs bewilligen. -/
theorem frage_garten_erdgrab :
    Ueberfuehrung.erdbestattungOrtZulaessig ⟨2026, 3, 1⟩ (.privat true false) = some false ∧
    Ueberfuehrung.erdbestattungOrtZulaessig ⟨2026, 3, 1⟩ (.privat true true) = some true := by decide

/-- **Frage:** Gibt Ihnen das Krematorium in Niederösterreich die Urne direkt mit, wenn Sie keine Bewilligung der Gemeinde
haben?
**Antwort:** Nein. Die Urne geht nur an ein befugtes Bestattungsunternehmen, an den Betreiber einer Bestattungsanlage oder an
Personen mit einer solchen Bewilligung. -/
theorem frage_urne_abholen :
    Ueberfuehrung.urneUebergabeZulaessig ⟨2026, 3, 1⟩ .angehoerige = some .nein ∧
    Ueberfuehrung.urneUebergabeZulaessig ⟨2026, 3, 1⟩ .bewilligtePerson = some .offen := by decide

/-- **Frage:** Kann eine Naturbestattungsanlage in Niederösterreich auf einem nur befristet gepachteten Grundstück bewilligt
werden?
**Antwort:** Nein. Nötig ist Eigentum oder ein dauerhaftes Recht am Grundstück, ein befristetes genügt nicht. Betreiben dürfen
solche Anlagen nur Gemeinden, Gemeindeverbände und anerkannte Kirchen. -/
theorem frage_befristete_pacht :
    Anlagen.bewilligungZuErteilen ⟨2026, 3, 1⟩ .naturbestattungsanlage (.sonstiges false) 0 .ja = some .nein ∧
    Anlagen.bewilligungZuErteilen ⟨2026, 3, 1⟩ .naturbestattungsanlage (.sonstiges true) 0 .ja = some .ja := by decide

/-- **Frage:** Ihr verstorbener Vater war bis zu seinem Tod Gemeindemitglied. Darf die Gemeinde in Niederösterreich Ihren
Antrag auf ein Grab ablehnen, weil ihre Friedhöfe für Gemeindefremde gesperrt sind?
**Antwort:** Nein, wegen dieser Sperre nicht. Für einen bestimmten von mehreren Friedhöfen kann es andere Gründe geben. -/
theorem frage_sperre_gemeindemitglied :
    Grabstellen.ablehnbar ⟨2026, 3, 1⟩ ⟨true, false, false, false⟩ true true true = some false ∧
    Grabstellen.ablehnbar ⟨2026, 3, 1⟩ ⟨false, false, false, false⟩ true true true = some true := by decide

/-- **Frage:** Ihr Grab ist heimgefallen und die Gemeinde hat den Heimfall am 2. März 2026 kundgemacht. Bleibt der Grabstein Ihr
Eigentum, wenn Sie ihn erst am 10. August 2026 abholen?
**Antwort:** Nein. Die vier Monate sind abgelaufen; der Stein geht auf die Gemeinde über, die auch Abtragungskosten
vorschreiben kann. -/
theorem frage_grabstein :
    Grabstellen.denkmalEigentum ⟨2026, 3, 2⟩ (some ⟨2026, 8, 10⟩) false = some .gemeinde ∧
    Grabstellen.denkmalEigentum ⟨2026, 3, 2⟩ (some ⟨2026, 6, 10⟩) false = some .bleibtDerPerson := by decide +kernel

/-- **Frage:** Darf auf einem Gemeindefriedhof in Niederösterreich die Verlängerung eines Grabes mehr kosten als die
Grabstellengebühr?
**Antwort:** Nein. Sie darf höchstens so hoch sein wie die Grabstellengebühr. -/
theorem frage_verlaengerungsgebuehr :
    Gebuehren.verlaengerungsHoechstgrenzeGewahrt ⟨2026, 3, 1⟩ 15000 20000 = some false := by decide

/-- **Frage:** Sie helfen in Niederösterreich auf einem Gemeindefriedhof selbst beim Öffnen des Grabes. Muss die Gemeinde
die Beerdigungsgebühr senken?
**Antwort:** Nein. Dafür gibt es laut Landesverwaltungsgericht keine Rechtsgrundlage. Ob Sie nach bürgerlichem Recht etwas
verlangen können, wurde nicht entschieden. -/
theorem frage_eigenleistung :
    Gebuehren.beerdigungsgebuehrCent ⟨2026, 3, 1⟩ 30000 10000 = some 30000 := by decide

/-- **Frage:** Sie verzichten in Niederösterreich vor Ablauf schriftlich auf ein noch unbelegtes Grab auf einem
Gemeindefriedhof. Bekommen Sie einen Teil der Gebühr zurück?
**Antwort:** Ja. Die Gemeinde hat das anteilige Guthaben festzustellen und zurückzuzahlen. Wie genau gerechnet wird, sagt das
Gesetz nicht. -/
theorem frage_noe_grab_rueckerstattung :
    Gebuehren.rueckerstattungAnspruch ⟨2030, 3, 1⟩ 2035 true true true false = some true := by decide

end AustrianLawLean.Fragen.BestattungNoeRest
