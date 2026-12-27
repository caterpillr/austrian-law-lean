import AustrianLawLean.BgldLBG.Totenbeschau
import AustrianLawLean.BgldLBG.Ueberfuehrung
import AustrianLawLean.BgldLBG.Anlagen
import AustrianLawLean.OoeLBG.Totenbeschau
import AustrianLawLean.OoeLBG.Pflicht
import AustrianLawLean.OoeLBG.Ueberfuehrung
import AustrianLawLean.OoeLBG.Anlagen

/-!
# Fragen: Todesfall, Obduktion, Überführung und Friedhöfe in Oberösterreich und im Burgenland

Beispielfragen an die Module `Totenbeschau`, `Pflicht`, `Ueberfuehrung` und `Anlagen`. Die Antworten gelten im Modell (siehe
Dateikopf der Module), mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungOoeBgldRest

/-- **Frage:** Ein Angehöriger stirbt in Oberösterreich zu Hause. Sie leben mit ihm im selben Haushalt. Muss dann trotzdem auch
der Vermieter oder die Hausverwaltung den Todesfall melden?
**Antwort:** Nein. Solange Sie als Familienangehörige oder Familienangehöriger im Haushalt da sind und melden können, trifft die
Pflicht Sie. Die später Genannten sind erst dran, wenn die früher Genannten fehlen oder nicht können. -/
theorem frage_ooe_anzeige :
    AustrianLawLean.OoeLBG.Totenbeschau.anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun _ => true)
      = some (some .angehoerigeImHaushalt) := by
  decide

/-- **Frage:** Darf in Oberösterreich eine Obduktion, die keine Behörde anordnet, gemacht werden, wenn von zwei Kindern der
verstorbenen Person eines zustimmt und eines nicht (und es weder eine Partnerin oder einen Partner noch eine letztwillige
Anordnung gibt)?
**Antwort:** Nein, wenn die Person nicht als Patientin oder Patient einer öffentlichen Krankenanstalt gestorben ist: Sind sich
Angehörige gleichen Grades uneinig, gilt die Einwilligung als nicht gegeben. In einer öffentlichen Krankenanstalt gelten
zusätzlich die Obduktionsregeln des Oö. Krankenanstaltengesetzes, die hier nicht geprüft werden. -/
theorem frage_ooe_obduktion :
    AustrianLawLean.OoeLBG.Totenbeschau.privateObduktion ⟨2026, 3, 1⟩ false .nichts [⟨.nachkomme 1, true⟩, ⟨.nachkomme 1, false⟩]
      = some .nein := by
  decide

/-- **Frage:** Ein Angehöriger ist in Oberösterreich vor mehr als einem Tag zu Hause gestorben. Die Totenbeschau ist schon
gemacht. Darf er dort ohne Zustimmung der
Totenbeschauerin oder des Totenbeschauers weiter aufgebahrt bleiben?
**Antwort:** Nein. Ohne Zustimmung ist die Aufbahrung im Sterbehaus nur bis 24 Stunden nach dem Tod zulässig. Wird die
Zustimmung versagt, kann die Entscheidung der Bürgermeisterin oder des Bürgermeisters beantragt werden; eine von einer
anerkannten Kirche vorgeschriebene Art der Aufbahrung ist gesondert geregelt. -/
theorem frage_ooe_aufbahrung :
    AustrianLawLean.OoeLBG.Pflicht.aufbahrungZulaessig ⟨2026, 3, 1⟩ .sterbehaus 25 true false false .nein = some .nein ∧
    AustrianLawLean.OoeLBG.Pflicht.aufbahrungZulaessig ⟨2026, 3, 1⟩ .sterbehaus 24 true false false .nein = some .ja := by
  decide

/-- **Frage:** Muss die Gemeinde in Oberösterreich die Kosten der Bestattung selbst tragen, wenn sie für eine verstorbene Person
sorgt, weil sich Angehörige nicht rechtzeitig kümmern?
**Antwort:** Nein. Sie kann sich das Geld von den Angehörigen holen, die zur Sorge verpflichtet sind. Mehrere haften gemeinsam
für den ganzen Betrag. -/
theorem frage_ooe_rueckgriff :
    AustrianLawLean.OoeLBG.Pflicht.rueckgriff ⟨2026, 3, 1⟩ true 2 false = some .aufforderung ∧
    AustrianLawLean.OoeLBG.Pflicht.solidarisch ⟨2026, 3, 1⟩ 2 = some true := by
  decide

/-- **Frage:** Brauchen Sie in Oberösterreich eine behördliche Bewilligung, um eine Urne von einem Ort in einen anderen zu
bringen?
**Antwort:** Nein, für die Urne nicht. War die Urne schon beigesetzt, gelten aber die Regeln, die auch für das Beisetzen oder
Aufbewahren gelten. -/
theorem frage_ooe_urne :
    AustrianLawLean.OoeLBG.Ueberfuehrung.bewilligungNoetig ⟨2026, 3, 1⟩ .urne true true = some .nein := by
  decide

/-- **Frage:** In Oberösterreich soll ein gerade Verstorbener (nicht aus einem Grab
enterdigt) in eine andere Gemeinde gebracht werden. Braucht das immer eine
Bewilligung?
**Antwort:** Nein. Nötig ist sie nur, wenn im Totenbeschauschein gesundheitliche Bedenken gegen die Überführung stehen. -/
theorem frage_ooe_ueberfuehrung :
    AustrianLawLean.OoeLBG.Ueberfuehrung.bewilligungNoetig ⟨2026, 3, 1⟩ .leiche true false = some .nein ∧
    AustrianLawLean.OoeLBG.Ueberfuehrung.bewilligungNoetig ⟨2026, 3, 1⟩ .leiche true true = some .ja := by
  decide

/-- **Frage:** Darf ein Gemeindefriedhof in Oberösterreich die Bestattung eines Menschen ablehnen, der aus dem Gebiet stammt,
für das der Friedhof bestimmt ist?
**Antwort:** Nein, außer gesetzliche Vorschriften stehen der Bestattung entgegen. -/
theorem frage_ooe_aufnahme :
    AustrianLawLean.OoeLBG.Anlagen.verweigerungUnzulaessig ⟨2026, 3, 1⟩ .kommunal true false = some (some true) := by
  decide

/-- **Frage:** Ein privates Krematorium in Oberösterreich bekommt einen neuen Eigentümer. Muss die Behörde ausdrücklich
zustimmen, damit die Weiterführung als genehmigt gilt?
**Antwort:** Nein. Der Wechsel ist anzuzeigen. Erlässt die Behörde nicht binnen drei Monaten einen anderslautenden Bescheid,
gilt die Weiterführung als genehmigt. -/
theorem frage_ooe_eigentuemerwechsel :
    AustrianLawLean.OoeLBG.Anlagen.weiterfuehrungGenehmigt ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ none = some .ja := by
  decide +kernel

/-- **Frage:** Sie wollen im Burgenland nach dem Tod eines Elternteils eine Thanatopraxie, also eine Aufbereitung zum
Abschiednehmen. Die verstorbene Person hat dazu nichts erklärt, die nahen Angehörigen sind einverstanden. Darf das
gemacht werden?
**Antwort:** Ja, ohne behördliche Bewilligung (§ 16 Abs 3 Satz 1), wenn die Leiche nicht wegen Bedenken gegen einen natürlichen
Tod unverändert bleiben muss (§ 5 Abs 3) und alles Nötige vorliegt: die erfolgte Totenbeschau, ein befugter Betrieb, geeignete Räume, der Auftrag der nahen
Angehörigen und deren Einverständnis (oder der erklärte Wille). -/
theorem frage_bgld_thanatopraxie :
    AustrianLawLean.BgldLBG.Totenbeschau.thanatopraxieZulaessig ⟨2026, 3, 1⟩ true true true true .keiner .ja = some .ja := by
  decide

/-- **Frage:** Darf im Burgenland die Leiche eines nahen Angehörigen schon überführt werden, bevor der Totenbeschaubefund da
ist?
**Antwort:** Nein. Eine Überführung vor dem Befund ist unzulässig. Eine Ausnahme kann für die Überführung zur behördlich
angeordneten Obduktion in Betracht kommen, das ist offen. Der bloße Abtransport vor der Totenbeschau nach § 5 Abs 2 ist eine
eigene Frage. -/
theorem frage_bgld_ueberfuehrung :
    AustrianLawLean.BgldLBG.Ueberfuehrung.ueberfuehrungZulaessig ⟨2026, 3, 1⟩ true false false = some .nein := by
  decide

/-- **Frage:** Kann im Burgenland ein Kind, das tot zur Welt kam, im Sarg der Mutter beerdigt werden, wenn beide gestorben sind?
**Antwort:** Ja. Sonst bekommt jede Leiche einen eigenen Sarg. -/
theorem frage_bgld_sarg :
    AustrianLawLean.BgldLBG.Ueberfuehrung.fremderSargZulaessig ⟨2026, 3, 1⟩ true true = some true := by
  decide

/-- **Frage:** Im Burgenland hat jemand niemanden, der für die Bestattung sorgen muss. Die Person wohnte in Wien und wird im
Burgenland tot gefunden. Muss dann die Fundgemeinde im Burgenland bestatten?
**Antwort:** Offen. Das Landesgesetz nennt die Fundgemeinde nur, wenn auch kein anderer Hauptwohnsitz in Österreich ermittelt
werden kann; für diesen Fall nennt es keine Gemeinde. -/
theorem frage_bgld_wohnsitz :
    AustrianLawLean.BgldLBG.Ueberfuehrung.besorgung ⟨2026, 3, 1⟩ false false
      (.anderswoInOesterreich : AustrianLawLean.BgldLBG.Ueberfuehrung.Wohnsitz String) "Jennersdorf" = some .nichtGeregelt := by
  decide

/-- **Frage:** Ein Friedhof im Burgenland wird aufgelassen. Darf das Grundstück schon zwanzig Jahre nach der letzten Bestattung
anders genutzt werden?
**Antwort:** Nein. Die Freigabe ist frühestens dreißig Jahre nach der letzten Bestattung möglich. -/
theorem frage_bgld_auflassung :
    AustrianLawLean.BgldLBG.Grab.freigabeFristGewahrt ⟨2045, 6, 1⟩ ⟨2025, 6, 1⟩ = some false := by
  decide +kernel

/-- **Frage:** Darf im Burgenland ein kirchlicher Friedhof Ihre Beerdigung (Sargbestattung) in einem Familiengrab ablehnen, nur weil Sie nicht
der Kirche angehören?
**Antwort:** Nein. Die Friedhofsordnung muss die Beerdigung in einem Familiengrab auch für Nichtangehörige zulassen. -/
theorem frage_bgld_familiengrab :
    AustrianLawLean.BgldLBG.Anlagen.fremdeZuzulassen ⟨2026, 3, 1⟩ true true true = some .ja := by
  decide

/-- **Frage:** Sie beauftragen im Burgenland einen Steinmetz mit Arbeiten am Grab, und er meldet sich nicht bei der
Friedhofsverwaltung an. Sie haben das weder verlangt noch
gewusst. Machen Sie sich selbst strafbar?
**Antwort:** Nein. Das Verbot trifft die Person, die die gewerblichen Arbeiten durchführt (Landesverwaltungsgericht Burgenland).
Anders, wenn Sie die unterlassene Anmeldung vorsätzlich veranlassen oder erleichtern (§ 7 VStG). -/
theorem frage_bgld_steinmetz :
    AustrianLawLean.BgldLBG.Anlagen.grabarbeitStrafbar ⟨2026, 3, 1⟩ false false false = some false := by
  decide

end AustrianLawLean.Fragen.BestattungOoeBgldRest
