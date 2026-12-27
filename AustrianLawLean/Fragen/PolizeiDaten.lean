import AustrianLawLean.SPG.DnaUntersuchung
import AustrianLawLean.SPG.ErkennungsdienstDaten
import AustrianLawLean.SPG.ErkennungsdienstLoeschung
import AustrianLawLean.SPG.Informationssammlung
import AustrianLawLean.SPG.Kennzeichenerfassung
import AustrianLawLean.SPG.Polizeidateien
import AustrianLawLean.SPG.Sicherheitsueberpruefung
import AustrianLawLean.SPG.Telekomauskunft
import AustrianLawLean.SPG.VerdeckteErmittlung
import AustrianLawLean.SPG.Videoueberwachung
import AustrianLawLean.VwGVG.Vorverfahren

/-!
# Fragen: Was die Polizei über Sie speichert, vom Fingerabdruck bis zum Notruf

Beispielfragen zu den §§ 51 bis 80 SPG. Die Antworten gelten im Modell; Annahmen und offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PolizeiDaten

open AustrianLawLean.Grundlagen.Wertung.Wertung

open SPG.Erkennungsdienst in
/-- **Frage:** Darf die Polizei nach einer Anzeige Ihre Fingerabdrücke nehmen? **Antwort:** Ja, aber in Österreich nicht bei jedem Verdacht. Es muss um eine vorsätzliche Straftat gehen, und die Abnahme muss nötig scheinen, um weitere gefährliche Angriffe zu verhindern; bei einer Tat im Rahmen einer kriminellen Verbindung wird das nicht eigens geprüft. Immer muss die Behörde für Ihren Fall begründen, dass die Abnahme unbedingt erforderlich ist. Bei einem fahrlässigen Unfall oder einer Verwaltungsübertretung geht es zur Vorbeugung nicht; zur Aufklärung der Tat gilt daneben die Strafprozessordnung. Auch ohne Verdacht darf die Polizei Ihre Abdrücke nehmen, zum Beispiel nach einem Einbruch in Ihre Wohnung, soweit das nötig ist, um sie von denen des Täters zu unterscheiden. -/
theorem frage_fingerabdruecke_anzeige :
    darfBehandeln (.verdacht beispielVerdacht nein ja nein) ja = ja ∧ darfBehandeln (.verdacht beispielVerdacht ja nein nein) ja = ja ∧ darfBehandeln (.verdacht beispielVerdacht nein nein nein) ja = nein ∧
    darfBehandeln (.verdacht { beispielVerdacht with gerichtlichVorsaetzlich := nein } nein ja ja) ja = nein ∧ darfBehandeln (.verdacht beispielVerdacht nein ja nein) nein = nein ∧ darfBehandeln (.verdacht beispielVerdacht ja nein nein) nein = nein ∧
    darfBehandeln (.spurenAussortieren ja ja ja) ja = ja ∧ darfBehandeln (.spurenAussortieren ja ja nein) ja = nein := by
  decide

open SPG.Erkennungsdienst in
/-- **Frage:** Sie sollen zur Polizei kommen, um Fingerabdrücke abzugeben. Dürfen Sie ablehnen? **Antwort:** Nicht einfach: In Österreich müssen Sie mitwirken, wenn die Voraussetzungen vorliegen. Die erste Aufforderung ist formlos und muss den Grund nennen; folgen Sie ihr nicht, muss die Behörde in der Regel einen Bescheid erlassen, außer Sie werden aus demselben Grund festgehalten oder sind zur Vernehmung schon in der Dienststelle. Gegen den Bescheid können Sie sich binnen vier Wochen ab Zustellung beschweren; bis zur Entscheidung müssen Sie ihn meist nicht befolgen, außer die Behörde schließt diese Wirkung aus. Steht die Pflicht fest, darf die Polizei sie mit Zwang durchsetzen, ohne in den Körper einzugreifen; wer festgehalten wird, kann dazu vorgeführt werden. Wehren Sie sich nicht körperlich, sondern mit der Beschwerde. -/
theorem frage_fingerabdruecke_ablehnen :
    naechsterSchritt ja false false .inFreiheit = .auffordern ∧ naechsterSchritt ja true false .inFreiheit = .bescheid ∧ VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧
    VwGVG.Vorverfahren.beschwerdeHatteWirkung true false false = true ∧ VwGVG.Vorverfahren.beschwerdeHatteWirkung true true false = false ∧
    naechsterSchritt ja true false .angehaltenDeswegen = .pflichtOhneBescheid ∧ naechsterSchritt ja true false .zurVernehmungDa = .pflichtOhneBescheid ∧
    naechsterSchritt nein true false .inFreiheit = .nichtErlaubt ∧ darfVorfuehren ja .angehaltenDeswegen = ja ∧ darfVorfuehren ja .inFreiheit = offen ∧ zwangErlaubt ja ja nein = ja ∧ zwangErlaubt ja ja ja = nein := by
  decide

open SPG.DnaUntersuchung in
/-- **Frage:** Darf die Polizei nach einem Ladendiebstahl einen DNA-Abstrich verlangen? **Antwort:** Nein, zur Vorbeugung in Österreich nicht, wenn es ein einfacher Diebstahl mit höchstens sechs Monaten Haft ist. Nötig ist der Verdacht einer vorsätzlichen Tat mit einer Höchststrafe von mindestens einem Jahr oder eines Sexualdelikts. Dazu muss zu befürchten sein, dass Sie weitere gefährliche Angriffe begehen und dabei DNA-Spuren hinterlassen; die Behörde muss für Ihren Fall begründen, dass der Abstrich unbedingt erforderlich ist. Wer gewerbsmäßig stiehlt oder einbricht, dem droht mehr als ein Jahr. Zur Aufklärung einer Tat gelten eigene Regeln der Strafprozessordnung. -/
theorem frage_dna_ladendiebstahl :
    darfErmitteln (.verdacht { beispielDna with hoechststrafe := some 6 }) ja = nein ∧ darfErmitteln (.verdacht beispielDna) ja = ja ∧ darfErmitteln (.verdacht { beispielDna with hoechststrafe := some 36 }) ja = ja ∧
    darfErmitteln (.verdacht { beispielDna with hoechststrafe := some 6, sexualdelikt := ja }) ja = ja ∧
    darfErmitteln (.verdacht { beispielDna with weitereAngriffe := nein }) ja = nein ∧ darfErmitteln (.verdacht { beispielDna with dabeiSpuren := nein }) ja = nein ∧ darfErmitteln (.verdacht beispielDna) nein = nein := by
  decide

open SPG.ErkennungsdienstLoeschung in
/-- **Frage:** Ihr Strafverfahren ist eingestellt. Löscht die Polizei Fingerabdrücke und Fotos von selbst? **Antwort:** Nicht automatisch: In Österreich muss sie das erst, wenn kein Verdacht mehr besteht und auch keine konkrete Gefahr weiterer Angriffe. Mit der Einstellung fällt der Verdacht nicht immer weg; bleibt er, darf die Polizei weiter speichern, solange das verhältnismäßig ist. Löscht sie wegen weggefallenen Verdachts, muss sie Sie verständigen, wenn sie Ihre Adresse kennt oder leicht feststellen kann. Sie können selbst Auskunft und Löschung nach dem Datenschutzgesetz verlangen, in der Regel bei der Landespolizeidirektion. -/
theorem frage_fingerabdruecke_loeschen :
    { beispielDaten with verdachtslage := ⟨nein, false, ja⟩ }.vonAmtsWegenLoeschen ⟨2027, 1, 1⟩ = ja ∧ { beispielDaten with verdachtslage := ⟨nein, false, ja⟩, konkreteGefahr := ja }.vonAmtsWegenLoeschen ⟨2027, 1, 1⟩ = nein ∧
    beispielDaten.vonAmtsWegenLoeschen ⟨2027, 1, 1⟩ = nein ∧ { beispielDaten with speichernVerhaeltnismaessig := nein }.vonAmtsWegenLoeschen ⟨2027, 1, 1⟩ = ja ∧ verstaendigen true true = ja ∧
    loeschweg .verdacht = .datenschutzgesetz ∧ (SPG.ErkennungsdienstDaten.Anliegen.loeschungsantrag false).zustaendig = .landespolizeidirektion ∧ (SPG.ErkennungsdienstDaten.Anliegen.auskunft false).zustaendig = .landespolizeidirektion := by
  decide +kernel

open SPG.Informationssammlung in
/-- **Frage:** Wie lange steht eine Anzeige gegen Sie im Fahndungscomputer der Polizei? **Antwort:** In Österreich längstens fünf Jahre ab der letzten Speicherung; besteht kein Verdacht mehr, ist der Eintrag gleich zu sperren. Gesperrt heißt: Die Polizei kann ihn nicht mehr abfragen, endgültig gelöscht wird er zwei Jahre später. Sie können schon früher die Löschung beantragen; die Behörde muss dann Ihren Fall abwägen und darf nicht nur auf die Frist verweisen. Mit dem Strafregister hat dieser Eintrag nichts zu tun. -/
theorem frage_anzeige_im_computer :
    Grund.strafverfahren.sperreAb beispielVerlauf = some ⟨2029, 3, 1⟩ ∧ Grund.strafverfahren.sperreAb { beispielVerlauf with weggefallen := some ⟨2024, 9, 10⟩ } = some ⟨2024, 9, 10⟩ ∧
    Grund.strafverfahren.loeschenAb beispielVerlauf = some ⟨2031, 3, 1⟩ ∧ ablehnungZulaessig false nein = nein ∧ ablehnungZulaessig true ja = nein := by
  decide +kernel

open SPG.Telekomauskunft in
/-- **Frage:** Darf die Polizei Ihr Handy orten, wenn Sie vermisst werden? **Antwort:** Ja, in Österreich auch ohne Gerichtsbeschluss, wenn Tatsachen dafür sprechen, dass Leben, Gesundheit oder Freiheit eines Menschen jetzt in Gefahr ist. Geortet werden darf das Handy des Gefährdeten, das eines Begleiters und das des Menschen, von dem die Gefahr ausgeht. Nur nicht erreichbar zu sein genügt nicht. Gespräche und Nachrichten erfährt die Polizei auf diesem Weg nicht. -/
theorem frage_handy_orten :
    darfOrten ja ja .desGefaehrdeten = ja ∧ darfOrten ja ja .derBegleitung = ja ∧ darfOrten ja ja .desGefaehrders = ja ∧ darfOrten ja ja .vonAnderen = nein ∧ darfOrten nein ja .desGefaehrdeten = nein ∧ darfOrten ja nein .desGefaehrdeten = nein := by
  decide

open SPG.Videoueberwachung in
/-- **Frage:** Wie lange darf die Polizei Aufnahmen ihrer Kameras an einem öffentlichen Platz speichern? **Antwort:** In Österreich höchstens 48 Stunden, außer sie braucht die Bilder, um eine Straftat zu verfolgen. Filmen darf sie dort nur, wenn Tatsachen gefährliche Angriffe befürchten lassen und es verhältnismäßig ist, und sie muss es vorher ankündigen. Bei großen Versammlungen und Fußballspielen nennt das Gesetz keine Stunden; dort muss sie löschen, sobald sie die Bilder nicht mehr braucht. -/
theorem frage_polizeikamera :
    (Anlass.oeffentlicherOrt ja).mussLoeschen 48 nein ja = nein ∧ (Anlass.oeffentlicherOrt ja).mussLoeschen 49 nein ja = ja ∧ (Anlass.oeffentlicherOrt ja).mussLoeschen 49 ja ja = nein ∧
    (Anlass.oeffentlicherOrt nein).darfFilmen ja ja = nein ∧ (Anlass.oeffentlicherOrt ja).darfFilmen nein ja = nein ∧ (Anlass.oeffentlicherOrt ja).darfFilmen ja nein = nein ∧ (Anlass.zusammenkunft ja).hoechstensStunden = none ∧ (Anlass.zusammenkunft ja).mussLoeschen 49 nein nein = ja := by
  decide

open SPG.VerdeckteErmittlung in
/-- **Frage:** Muss ein verdeckter Ermittler zugeben, dass er Polizist ist, wenn Sie ihn fragen? **Antwort:** Nein, wenn er in Österreich zulässig verdeckt ermittelt. Das darf die Polizei nach dem Sicherheitspolizeigesetz nur, wenn sie einen gefährlichen Angriff oder eine schwere kriminelle Verbindung sonst nicht oder nur viel schwerer abwehren könnte. In Ihre Wohnung darf er nur mit Ihrem Einverständnis; gibt er sich als jemand aus, der ein Recht auf Zutritt hat, gilt es nicht. Fragt die Polizei offen, muss sie sagen, dass sie amtlich fragt und dass Ihre Auskunft freiwillig ist. -/
theorem frage_verdeckter_ermittler :
    mussHinweisen nein (darfVerdecktFragen ja .gefaehrlicherAngriff) = nein ∧ mussHinweisen nein (darfVerdecktFragen nein .gefaehrlicherAngriff) = ja ∧ darfVerdecktFragen ja (.kriminelleVerbindung ja) = ja ∧
    darfVerdecktFragen ja (.kriminelleVerbindung nein) = nein ∧ darfInWohnung ja nein = ja ∧ darfInWohnung ja ja = nein ∧ darfInWohnung nein nein = nein := by
  decide

open SPG.Kennzeichenerfassung in
/-- **Frage:** Darf die Polizei im Vorbeifahren automatisch Ihr Autokennzeichen erfassen? **Antwort:** Ja, in Österreich verdeckt, aber nur zur Fahndung. Automatisch mit den Fahndungslisten abgleichen darf sie gleich nach der Erfassung nur das Kennzeichen; ohne Treffer sind die Daten zu löschen. Menschen im Bild muss sie unkenntlich machen. Länger als 72 Stunden in einer Woche darf das Gerät nur an Durchzugsrouten oder nach einer Risikoanalyse am selben Ort stehen. -/
theorem frage_kennzeichen_scan :
    darfErfassen true nein nein = ja ∧ darfErfassen false nein nein = nein ∧ personenGeschuetzt ja nein nein = nein ∧ personenGeschuetzt ja ja ja = ja ∧ darfAbgleichen true .kennzeichen = ja ∧ darfAbgleichen true .marke = nein ∧ mussLoeschen false = true ∧
    standortErlaubt 72 false none ⟨2026, 6, 1⟩ = true ∧ standortErlaubt 73 false none ⟨2026, 6, 1⟩ = false ∧ standortErlaubt 73 true none ⟨2026, 6, 1⟩ = true ∧ standortErlaubt 73 false (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = true := by
  decide +kernel

open SPG.Sicherheitsueberpruefung in
/-- **Frage:** Darf Ihr Arbeitgeber Sie ohne Ihre Zustimmung von der Polizei überprüfen lassen? **Antwort:** Nein, für eine Stelle in einem Unternehmen braucht die Sicherheitsüberprüfung in Österreich Ihre Einwilligung, auch dafür, dass der Arbeitgeber das Ergebnis erfährt. Vorgesehen ist sie für bestimmte Stellen, etwa mit Zugang zu vertraulicher Information, deren Missbrauch dem Unternehmen oder wichtiger Infrastruktur schwer schaden würde. Für einen Job ohne solche Aufgaben gibt es sie nicht. Ob Sie die Stelle ohne Überprüfung bekommen oder behalten, sagt das Sicherheitspolizeigesetz nicht. -/
theorem frage_ueberpruefung_arbeitgeber :
    (Fall.unternehmen true ja nein).darfPruefen false = nein ∧ (Fall.unternehmen true ja nein).darfPruefen true = ja ∧ (Fall.unternehmen true nein ja).darfPruefen true = ja ∧ Fall.andererJob.darfPruefen true = nein ∧
    (Fall.unternehmen true ja nein).darfErgebnisWeitergeben ja false = nein ∧ (Fall.unternehmen true ja nein).darfErgebnisWeitergeben ja true = ja := by
  decide

open SPG.ErkennungsdienstDaten in
/-- **Frage:** Darf die Polizei Ihr Foto als Fahndungsfoto an die Medien geben? **Antwort:** Ja, nach dem Sicherheitspolizeigesetz, in Österreich aber nur, wenn es verhältnismäßig ist und einer von drei Gründen vorliegt; im Strafverfahren gelten eigene Regeln. Der erste: Sie sind nach angeordneter Festnahme auf der Flucht, und es geht um ein Verbrechen oder ein vorsätzliches Vergehen mit mehr als einem Jahr Höchststrafe. Der zweite: Tatsachen sprechen dafür, dass die Veröffentlichung weitere gefährliche Angriffe verhindert. Der dritte: Ihre Identität lässt sich anders kaum klären, zum Beispiel wenn Sie hilflos gefunden werden. Das gilt für Bilder, die die Polizei bei einer erkennungsdienstlichen Behandlung gemacht hat. -/
theorem frage_fahndungsfoto :
    Herkunft.verdacht.weitergabe false (.medien (.flucht true true true 60)) ja = ja ∧ Herkunft.verdacht.weitergabe false (.medien (.flucht true false true 13)) ja = ja ∧ Herkunft.verdacht.weitergabe false (.medien (.flucht true false true 12)) ja = nein ∧
    Herkunft.verdacht.weitergabe false (.medien (.weitereAngriffe ja)) ja = ja ∧ (Herkunft.identitaet true).weitergabe false (.medien (.identitaetKlaeren ja)) ja = ja ∧ Herkunft.verdacht.weitergabe false (.medien (.weitereAngriffe nein)) ja = nein ∧
    Herkunft.verdacht.weitergabe false (.medien (.flucht true true true 60)) nein = nein := by
  decide

open SPG.Polizeidateien in
/-- **Frage:** Wie lange speichert die Polizei Ihren Notruf? **Antwort:** In Österreich höchstens drei Monate die Aufnahme des Gesprächs und höchstens 18 Monate die übrigen Daten. Die übrigen Daten muss sie schon früher löschen, wenn der Einsatz beendet und ausgewertet ist. Ein Notruf vom 10. Februar 2026 darf also bis 10. Mai 2026 gespeichert bleiben, die übrigen Daten längstens bis 10. August 2027. -/
theorem frage_notruf_gespeichert :
    Daten.notrufgespraech.letzterTag ⟨2026, 2, 10⟩ = some ⟨2026, 5, 10⟩ ∧ Daten.notrufSonstiges.letzterTag ⟨2026, 2, 10⟩ = some ⟨2027, 8, 10⟩ ∧ Daten.notrufSonstiges.vorzeitigLoeschen true = some true := by
  decide +kernel

end AustrianLawLean.Fragen.PolizeiDaten
