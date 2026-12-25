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

/-- **Frage:** Im Burgenland wurde Ihr Angehöriger am 3. Mai 2020 beigesetzt. Darf die Leiche am 3. Mai 2030 auf Ihren Antrag
enterdigt werden, wenn Ihre Gründe glaubhaft sind und keine gesundheitlichen Bedenken bestehen?
**Antwort:** Nein. Zuerst muss die Mindestruhezeit von zehn Jahren ganz abgelaufen sein. Ab dem 4. Mai 2030 kann die Enterdigung bewilligt werden. -/
theorem frage_bgld_enterdigung :
    AustrianLawLean.BgldLBG.Grab.enterdigung ⟨2030, 5, 3⟩ ⟨2020, 5, 3⟩ false .ja .nein = some .ruhefrist ∧
    AustrianLawLean.BgldLBG.Grab.enterdigung ⟨2030, 5, 4⟩ ⟨2020, 5, 3⟩ false .ja .nein = some .bewilligungMoeglich :=
  by decide

/-- **Frage:** Können Sie im Burgenland schon für den bloßen Versuch eines Verstoßes gegen das Bestattungsgesetz bestraft werden?
**Antwort:** Ja, wenn Sie vorsätzlich handeln und nicht freiwillig aufgeben. Die Geldstrafe beträgt höchstens 1.000 Euro. -/
theorem frage_bgld_versuch :
    AustrianLawLean.BgldLBG.Strafen.strafbarkeit ⟨2026, 3, 1⟩ ⟨true, false, true, true, false, false⟩ = some (.uebertretung 100000) ∧
    AustrianLawLean.BgldLBG.Strafen.strafbarkeit ⟨2026, 3, 1⟩ ⟨true, false, true, true, true, false⟩ = some .nichtErfasst ∧
    AustrianLawLean.BgldLBG.Strafen.strafbarkeit ⟨2026, 3, 1⟩ ⟨true, false, true, false, false, false⟩ = some .nichtErfasst :=
  by decide

/-- **Frage:** Sie haben am 1. Mai 2020 ein Erdgrab auf einem Gemeindefriedhof in Niederösterreich bekommen. Endet Ihr Recht daran
schon am 30. April 2030?
**Antwort:** Nein. Die Jahre zählen erst ab dem nächsten 1. Jänner. Ihr Recht endet am 31. Dezember 2030. -/
theorem frage_noe_erdgrab :
    AustrianLawLean.NOeBestG.Grab.endeJahr ⟨2020, 5, 1⟩ .erdgrab = some 2030 :=
  by decide

/-- **Frage:** Ein Elternteil, dem ein Grab auf einem Gemeindefriedhof in Niederösterreich zustand, ist am 10. Februar 2026
gestorben. Können Sie als Kind noch am 11. Mai 2026 den Eintritt in dieses Recht beantragen?
**Antwort:** Ja, wenn Sie den Antrag schriftlich stellen. Die drei Monate enden an einem Sonntag, deshalb läuft die Frist bis Montag, den 11. Mai. Ein mündlicher Antrag zählt nicht. -/
theorem frage_noe_eintritt :
    AustrianLawLean.NOeBestG.Grab.antragWirksam ⟨2026, 2, 10⟩ ⟨.kind, ⟨2026, 5, 11⟩, true⟩ = some .ja ∧
    AustrianLawLean.NOeBestG.Grab.antragWirksam ⟨2026, 2, 10⟩ ⟨.kind, ⟨2026, 5, 11⟩, false⟩ = some .nein :=
  by decide +kernel

/-- **Frage:** Sie dürfen in Oberösterreich die Urne eines Angehörigen zu Hause aufbewahren. Dürfen Sie die Asche dort im Garten
verstreuen?
**Antwort:** Nein. Außerhalb eines Friedhofs oder Urnenhains dürfen Sie weder die Asche verstreuen noch die Urne in ein Gewässer versenken. Für eine kleine Teilmenge zum Gedenken, die nahe Angehörige bekommen können, ist das an nicht allgemein zugänglichen Orten offen. -/
theorem frage_ooe_verstreuen :
    AustrianLawLean.OoeLBG.Grab.versenkenOderVerstreuenAussen ⟨2026, 1, 1⟩ = some false ∧
    AustrianLawLean.OoeLBG.Grab.teilascheZulaessig ⟨2026, 1, 1⟩ false .kind = some true ∧
    AustrianLawLean.OoeLBG.Grab.teilascheOrtVerboten ⟨2026, 1, 1⟩ false = some false :=
  by decide

/-- **Frage:** Sie möchten in Oberösterreich die Leiche eines Angehörigen umbetten lassen, und gesundheitliche Bedenken bestehen
nicht. Muss der Bürgermeister die Enterdigung bewilligen?
**Antwort:** Ja. Ohne gesundheitliche Bedenken ist er dazu verpflichtet. -/
theorem frage_ooe_enterdigung :
    AustrianLawLean.OoeLBG.Grab.enterdigung ⟨2026, 1, 1⟩ false .nein = some .zuBewilligen :=
  by decide

/-- **Frage:** In Salzburg wird am 1. März 2026 jemand in Ihrem Erdgrab auf einem Gemeindefriedhof bestattet, und Ihr Recht am Grab
endet am 28. Februar 2036. Muss es verlängert werden?
**Antwort:** Ja. Nach der Bestattung müssen zehn Jahre Ruhezeit gesichert sein, und Ihr Recht endet vorher. -/
theorem frage_sbg_verlaengern :
    AustrianLawLean.SbgLBG.Grab.verlaengerungNoetig ⟨2026, 3, 1⟩ ⟨2036, 2, 28⟩ false = some true :=
  by decide

/-- **Frage:** Eine Salzburger Gemeinde verlangt für eine Enterdigung auf ihrem Friedhof das Dreifache der Gebühr für eine
Beisetzung. Hält sich das an die gesetzliche Grenze?
**Antwort:** Nein. Die Gebühr soll höchstens das Zweieinhalbfache betragen. Ob eine höhere Gebühr rechtswidrig wäre, ist damit noch nicht entschieden. -/
theorem frage_sbg_gebuehr :
    AustrianLawLean.SbgLBG.Grab.enterdigungsgebuehrImRahmen ⟨2026, 1, 1⟩ false 20000 60000 = some false :=
  by decide

/-- **Frage:** Ihre Familie hat in Vorarlberg vor 1970 ein Grabrecht ohne Befristung an einem Grab auf einem Gemeindefriedhof
erhalten, der schon damals der Gemeinde gehörte, und es nie verlängert. Besteht dieses Recht 2026 noch?
**Antwort:** Nein. Solche Rechte sind spätestens Ende 1999 erloschen. -/
theorem frage_vbg_altrecht :
    AustrianLawLean.VbgBestG.Grab.altrechtErloschen ⟨2026, 1, 1⟩ false false = some true :=
  by decide

/-- **Frage:** Können Sie in Vorarlberg für jeden Verstoß gegen eine Friedhofsordnung bestraft werden?
**Antwort:** Nein. Strafbar ist nur ein gröblicher Verstoß. -/
theorem frage_vbg_ordnung :
    AustrianLawLean.VbgBestG.Strafen.strafbarkeit ⟨2026, 1, 1⟩ ⟨false, false, true, false, false, false⟩ = some .nichtErfasst :=
  by decide

/-- **Frage:** Drohen in Niederösterreich für einen Betrieb ohne Bewilligung höhere Strafen als für eine Enterdigung ohne
Bewilligung?
**Antwort:** Ja, bis zu 5.000 Euro statt 1.000 Euro, wenn es um eine Bestattungsanlage oder ein Krematorium geht. Die höhere Grenze gilt auch, wenn Auflagen der Bewilligung nicht erfüllt werden. -/
theorem frage_noe_strafrahmen :
    AustrianLawLean.NOeBestG.Strafen.hoechstCent .anlageOhneBewilligung = 500000 ∧
    AustrianLawLean.NOeBestG.Strafen.hoechstCent .auflagenVerletzt = 500000 ∧
    AustrianLawLean.NOeBestG.Strafen.hoechstCent .enterdigung = 100000 :=
  by decide

/-- **Frage:** Können Sie in Salzburg für den bloßen Versuch eines Verstoßes gegen das Bestattungsgesetz bestraft werden?
**Antwort:** Nein. Das Gesetz erklärt den Versuch nicht für strafbar. -/
theorem frage_sbg_versuch :
    AustrianLawLean.SbgLBG.Strafen.strafbarkeit ⟨2026, 1, 1⟩ ⟨true, true, false, false⟩ = some .nichtErfasst :=
  by decide

/-- **Frage:** Sie haben am 1. April 2024 in Oberösterreich eine bewilligungspflichtige Bestattungshandlung ohne Bewilligung
vorgenommen. Gilt dafür der heutige Strafrahmen von 3.000 Euro?
**Antwort:** Nein. Die heutige Strafregel gilt erst seit 19. April 2024. Für Ihre Tat zählt das damals geltende Recht. -/
theorem frage_ooe_alte_tat :
    AustrianLawLean.OoeLBG.Strafen.strafbarkeit ⟨2024, 4, 1⟩ ⟨false, true, false, false, false, false, false, false, false⟩ = none ∧
    AustrianLawLean.OoeLBG.Strafen.strafbarkeit ⟨2024, 4, 19⟩ ⟨false, true, false, false, false, false, false, false, false⟩ = some (.uebertretung 300000) :=
  by decide

end AustrianLawLean.Fragen.BestattungGrabStrafen
