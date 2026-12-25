import AustrianLawLean.BgldLBG.Grab
import AustrianLawLean.BgldLBG.Strafen
import AustrianLawLean.NOeBestG.Grab
import AustrianLawLean.NOeBestG.Strafen
import AustrianLawLean.OoeLBG.Grab
import AustrianLawLean.OoeLBG.Strafen
import AustrianLawLean.SbgLBG.Grab
import AustrianLawLean.SbgLBG.Strafen
import AustrianLawLean.VbgBestG.Grab
import AustrianLawLean.VbgBestG.Strafen

/-!
# Fragen: Grabrecht, Enterdigung und Strafen der Bestattungsgesetze in fünf Ländern

Beispielfragen an die Module `Grab` und `Strafen` der Bestattungsgesetze Burgenland, Niederösterreich, Oberösterreich,
Salzburg und Vorarlberg. Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Lesarten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungGrabStrafen

/-- **Frage:** Im Burgenland wurde eine Leiche am 3. Mai 2020 beigesetzt. Darf sie am 3. Mai 2030 auf Antrag naher Angehöriger enterdigt werden, wenn alle Gründe glaubhaft sind und keine sanitätspolizeilichen Bedenken bestehen?
**Antwort:** Nein, die Mindestruhefrist von zehn Jahren (§ 27 Abs 1) ist erst mit dem Ablauf dieses Tages vorbei (Lesart). -/
theorem frage_bgld_enterdigung :
    AustrianLawLean.BgldLBG.Grab.enterdigung ⟨2030, 5, 3⟩ ⟨2020, 5, 3⟩ false .ja .nein = some .ruhefrist :=
  by decide

/-- **Frage:** Ist im Burgenland schon der Versuch einer Übertretung des Bestattungsgesetzes strafbar?
**Antwort:** Ja, wenn er vorsätzlich ist und nicht freiwillig aufgegeben wird (§ 41 Abs 2, § 8 VStG); die Höchststrafe ist 1 000 Euro. -/
theorem frage_bgld_versuch :
    AustrianLawLean.BgldLBG.Strafen.strafbarkeit ⟨2026, 3, 1⟩ ⟨true, false, true, true, false, false⟩ = some (.uebertretung 100000) :=
  by decide

/-- **Frage:** Ein Erdgrab auf einem Gemeindefriedhof in Niederösterreich wurde am 1. Mai 2020 begründet. Endet das Benützungsrecht schon am 30. April 2030?
**Antwort:** Nein, die Fristen zählen vom nächstfolgenden Jahresbeginn an (§ 27 Abs 8): Das Recht endet mit dem 31. Dezember 2030. -/
theorem frage_noe_erdgrab :
    AustrianLawLean.NOeBestG.Grab.endeJahr ⟨2020, 5, 1⟩ .erdgrab = some 2030 :=
  by decide

/-- **Frage:** Auf einem Gemeindefriedhof in Niederösterreich ist die Grabberechtigte am 10. Februar 2026 gestorben. Kann ihr Kind noch am 11. Mai 2026 schriftlich den Eintritt in das Benützungsrecht beantragen?
**Antwort:** Ja, die drei Monate enden am Sonntag, dem 10. Mai, und die Frist läuft bis zum nächsten Werktag (§ 28 Abs 2, § 33 Abs 2 AVG). Ein mündlicher Antrag wäre nicht wirksam (LVwG-AV-1073/001-2018). -/
theorem frage_noe_eintritt :
    AustrianLawLean.NOeBestG.Grab.antragWirksam ⟨2026, 2, 10⟩ ⟨.kind, ⟨2026, 5, 11⟩, true⟩ = .ja :=
  by decide +kernel

/-- **Frage:** Ist in Oberösterreich das Verstreuen von Asche im eigenen Garten erlaubt, wenn die Gemeinde die Urne dort zu verwahren bewilligt hat?
**Antwort:** Nein, außerhalb einer Bestattungsanlage ist weder das Versenken in ein Gewässer noch das Verstreuen zulässig (§ 21a Abs 4). Nur für die kleine Teilmenge, die nahe Angehörige zum Gedenken bekommen können (§ 20 Abs 5), lässt das Modell es an nicht allgemein zugänglichen Orten offen (§ 21a Abs 5). -/
theorem frage_ooe_verstreuen :
    AustrianLawLean.OoeLBG.Grab.versenkenOderVerstreuenAussen ⟨2026, 1, 1⟩ true = some false :=
  by decide

/-- **Frage:** Muss in Oberösterreich der Bürgermeister eine Enterdigung bewilligen, wenn keine sanitätspolizeilichen Bedenken bestehen?
**Antwort:** Ja, § 26 Abs 2: „Der Bürgermeister hat die Enterdigung zu bewilligen, wenn sanitätspolizeiliche Bedenken nicht entgegenstehen.“ -/
theorem frage_ooe_enterdigung :
    AustrianLawLean.OoeLBG.Grab.enterdigung ⟨2026, 1, 1⟩ false .nein = some .zuBewilligen :=
  by decide

/-- **Frage:** In Salzburg wird am 1. März 2026 in einem Erdgrab eines Gemeindefriedhofs bestattet, das Benutzungsrecht läuft bis 28. Februar 2036. Muss es verlängert werden?
**Antwort:** Ja, die Mindestruhefrist von zehn Jahren ab der Bestattung muss gewährleistet sein (§ 29 Abs 4). -/
theorem frage_sbg_verlaengern :
    AustrianLawLean.SbgLBG.Grab.verlaengerungNoetig ⟨2026, 3, 1⟩ ⟨2036, 2, 28⟩ false = some true :=
  by decide

/-- **Frage:** Hält in Salzburg auf einem Gemeindefriedhof eine Enterdigungsgebühr im Dreifachen der Beisetzungsgebühr die Grenze des § 40 ein?
**Antwort:** Nein, sie soll das Zweieinhalbfache nicht übersteigen. Ob eine höhere Gebühr rechtswidrig wäre, sagt das Modell nicht. -/
theorem frage_sbg_gebuehr :
    AustrianLawLean.SbgLBG.Grab.enterdigungsgebuehrImRahmen ⟨2026, 1, 1⟩ false 20000 60000 = some false :=
  by decide

/-- **Frage:** Ist in Vorarlberg ein vor 1970 auf unbegrenzte Zeit eingeräumtes Grabrecht an einer Grabstätte eines Gemeindefriedhofs, das nie verlängert wurde, im Jahr 2026 erloschen, wenn die Gemeinde den Friedhof schon 1969 erhielt?
**Antwort:** Ja, solche Rechte erloschen binnen 30 Jahren nach dem Inkrafttreten (§ 66 Abs 3). -/
theorem frage_vbg_altrecht :
    AustrianLawLean.VbgBestG.Grab.altrechtErloschen ⟨2026, 1, 1⟩ false false = some true :=
  by decide

/-- **Frage:** Ist in Vorarlberg jeder Verstoß gegen die Friedhofsordnung strafbar?
**Antwort:** Nein, nur ein gröblicher (§ 65 Abs 1 lit c). -/
theorem frage_vbg_ordnung :
    AustrianLawLean.VbgBestG.Strafen.strafbarkeit ⟨2026, 1, 1⟩ ⟨false, false, true, false, false, false⟩ = some .nichtErfasst :=
  by decide

/-- **Frage:** Beträgt der Strafrahmen in Niederösterreich für den Betrieb einer Bestattungsanlage ohne Bewilligung mehr als für eine Enterdigung ohne Bewilligung?
**Antwort:** Ja, 5 000 Euro statt 1 000 Euro (§ 40 Abs 2). -/
theorem frage_noe_strafrahmen :
    AustrianLawLean.NOeBestG.Strafen.hoechstCent .anlageOhneBewilligung = 500000 ∧ AustrianLawLean.NOeBestG.Strafen.hoechstCent .enterdigung = 100000 :=
  by decide

/-- **Frage:** Ist der Versuch einer Übertretung des Salzburger Leichen- und Bestattungsgesetzes strafbar?
**Antwort:** Nein, § 46 erklärt ihn nicht für strafbar (§ 8 Abs 1 VStG). -/
theorem frage_sbg_versuch :
    AustrianLawLean.SbgLBG.Strafen.strafbarkeit ⟨2026, 1, 1⟩ ⟨true, true, false, false⟩ = some .nichtErfasst :=
  by decide

/-- **Frage:** Gilt in Oberösterreich der Strafrahmen von 3.000 Euro auch für eine Tat am 1. April 2024?
**Antwort:** Offen: Die Fassung gilt erst seit 19. April 2024; das Modell sagt für frühere Taten nichts. Die Vorfassung sah höchstens 220 Euro vor, in besonders schweren Fällen oder bei Wiederholung daneben Arrest bis zu einer Woche. -/
theorem frage_ooe_alte_tat :
    AustrianLawLean.OoeLBG.Strafen.strafbarkeit ⟨2024, 4, 1⟩ ⟨true, false, false, false, false, false, false, false, false⟩ = none :=
  by decide

end AustrianLawLean.Fragen.BestattungGrabStrafen
