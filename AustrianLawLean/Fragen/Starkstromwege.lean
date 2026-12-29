import AustrianLawLean.StWG.Geltung
import AustrianLawLean.StWG.Vorarbeiten
import AustrianLawLean.StWG.Erloeschen
import AustrianLawLean.StWG.Leitungsrecht
import AustrianLawLean.StWG.Enteignung
import AustrianLawLean.StWG.Strafen

/-!
# Fragen: Stromleitungen (Starkstromwegegesetze)

Beispielfragen an die Module unter `StWG`. Die Antworten gelten im Modell (Fassungen in `StWG.Gesetze`; Kärnten,
Niederösterreich, Salzburg und Tirol sind nicht modelliert).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Starkstromwege

open AustrianLawLean.StWG AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Eine Freileitung mit 30 000 Volt soll von Wien nach Niederösterreich führen. Gilt das Wiener
    Starkstromwegegesetz?
    **Antwort:** Nein. Die Leitung erstreckt sich auf zwei Länder, also gilt das Starkstromwegegesetz 1968 des Bundes. -/
theorem frage_grenze_wien : anwendung beispielUeberGrenze = some (.gesetz .bund) := by decide

/-- **Frage:** Braucht in der Steiermark eine Freileitung mit 1 001 Volt eine Bewilligung, wenn keine Zwangsrechte
    gebraucht werden und sie weder Eigenkraftanlage noch Anbindung eines Kabels ist?
    **Antwort:** Ja. Von der Bewilligung ausgenommen sind Freileitungen nur bis 1 000 Volt (§ 3 Abs 2 Stmk). -/
theorem frage_stmk_freileitung :
    vonBewilligungAusgenommen .stmk ⟨2026, 3, 2⟩ { beispielKabel with volt := 1001, freileitung := true } = some false ∧
      vonBewilligungAusgenommen .stmk ⟨2026, 3, 2⟩ { beispielKabel with volt := 1000, freileitung := true } = some true := by
  decide

/-- **Frage:** In Oberösterreich sollen Vorarbeiten auf fremden Grundstücken am 10. März 2026 beginnen; die Gemeinde hat
    die Bewilligung erst am 4. März angeschlagen. Ist das rechtzeitig?
    **Antwort:** Nein. Die Kundmachung muss spätestens eine Woche vor der Aufnahme erfolgen (§ 5 Abs 3 Oö). -/
theorem frage_ooe_anschlag : kundmachungRechtzeitig .ooe ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 10⟩ = some .nein := by
  decide

/-- **Frage:** In Vorarlberg wurde die Bewilligung für Vorarbeiten am 4. März 2026 veröffentlicht. Darf der Berechtigte am
    18. März beginnen?
    **Antwort:** Nein. Die Veröffentlichungsfrist beträgt zwei Wochen, begonnen werden darf erst nach ihrem Ablauf
    (§ 5 Abs 6 Vbg), ab dem 19. März. Bei Bohrungen oder Ausästungen kommt die Verständigung des Eigentümers hinzu. -/
theorem frage_vbg_vorarbeiten :
    vbgSperreAbgelaufen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 18⟩ = some .nein ∧
      vbgSperreAbgelaufen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 19⟩ = some .ja := by
  decide

/-- **Frage:** Im Burgenland ist die Baubewilligung am 10. Jänner 2024 rechtskräftig geworden, bis 1. März 2027 wurde
    nicht gebaut und nicht um Verlängerung angesucht. Gilt die Bewilligung noch?
    **Antwort:** Nein, sie ist erloschen: Mit dem Bau muss innerhalb von drei Jahren begonnen werden (§ 10 Abs 1 lit a
    Bgld). Die Behörde hat das mit Bescheid festzustellen. -/
theorem frage_bgld_erloschen :
    fristStand .bgld .baubeginn beispielAnker ⟨2027, 3, 1⟩ none none = some .erloschen ∧
      feststellungsbescheidVorgesehen .bgld = true := by
  decide

/-- **Frage:** Eine Vorarlberger Leitung steht seit 10. Jänner 2024 still, die Behörde hat nie festgestellt, ob das
    begründet ist. Ist die Bewilligung am 12. Jänner 2027 erloschen?
    **Antwort:** Ja, sofern keine Verlängerung erteilt oder rechtzeitig beantragt wurde: In Vorarlberg genügt eine Unterbrechung von mehr als drei
    Jahren (§ 10 Abs 1 lit e). Nach dem Bundesgesetz braucht es die Feststellung der Behörde. -/
theorem frage_vbg_unterbrechung :
    unterbrechungErloschen .vbg beispielAnker ⟨2027, 1, 12⟩ none .nein none .nein = some .ja ∧
      unterbrechungErloschen .bund beispielAnker ⟨2027, 1, 12⟩ none .nein none .nein = some .nein := by
  decide

/-- **Frage:** Auf ein rechtzeitiges Ansuchen hat die steirische Behörde die Frist für den Baubeginn (10. Jänner 2027) um zwei
    Jahre verlängert. Steht fest, ob die Bewilligung am 1. März 2027 erloschen ist?
    **Antwort:** Offen. Die Behörde darf höchstens um ein Jahr verlängern (§ 9 Abs 3 Stmk); ob ein Bescheid, der darüber
    hinausgeht, trotzdem gilt, ist offen. -/
theorem frage_stmk_verlaengerung :
    fristStand .stmk .baubeginn beispielAnker ⟨2027, 3, 1⟩ none
      (some ⟨⟨2026, 12, 1⟩, .ja, some ⟨2029, 1, 10⟩⟩) = some .offen := by
  decide

/-- **Frage:** Muss ich für eine Leitung, die nur in Wien liegt, ein Leitungsrecht auf meinem Grundstück dulden?
    **Antwort:** Nein, ein Leitungsrecht gibt es nach dem Wiener Starkstromwegegesetz nicht. Möglich ist die Enteignung
    (§ 10), wenn der dauernde Bestand der Anlage sie erfordert. -/
theorem frage_wien_leitungsrecht : einraeumung .wien ⟨2026, 3, 2⟩ beispielAntrag = some .nichtGeregelt := by decide

/-- **Frage:** Ich habe als Eigentümer in Vorarlberg eine Verständigung über eine Ausästung bekommen. Darf der
    Leitungsberechtigte ohne vorherige Aufforderung an mich und ohne Monatsfrist selbst ausästen?
    **Antwort:** Ja (§ 13 Abs 2 Vbg). Nach dem Bundesgesetz müsste er erst auffordern und einen Monat warten, außer bei
    Gefahr im Verzug. -/
theorem frage_vbg_ausaestung :
    darfSelbstAusaesten .vbg ⟨2026, 3, 2⟩ none ⟨2026, 3, 5⟩ .nein true false = some .ja ∧
      darfSelbstAusaesten .bund ⟨2026, 3, 2⟩ none ⟨2026, 3, 5⟩ .nein true false = some .nein := by
  decide

/-- **Frage:** Eine Leitung liegt nur in Tirol. Gilt dafür das Starkstromwegegesetz 1968 des Bundes?
    **Antwort:** Nein. Bleibt die Leitung in Tirol, gilt das Tiroler Landesrecht; was es verlangt, steht dort. -/
theorem frage_tirol : anwendung { beispielUeberGrenze with laender := [.tirol] } = some (.nichtModelliert .tirol) := by
  decide

/-- **Frage:** Darf ein Enteignungsbescheid nach dem Bundesgesetz vollstreckt werden, bevor die Entschädigung bezahlt ist?
    **Antwort:** Nein. Vorher muss die Entschädigung oder die vorläufige Sicherstellung an den Enteigneten ausbezahlt oder
    gerichtlich hinterlegt sein (§ 20 lit d). -/
theorem frage_vollstreckbar : enteignungZahlungErfuellt .bund ⟨2026, 3, 2⟩ false = some .nein := by decide

/-- **Frage:** Droht in Oberösterreich für eine ohne Bewilligung errichtete Leitung eine Geldstrafe bis 2 200 Euro?
    **Antwort:** Ja (§ 23 Abs 1 Oö), oder Arrest bis zu sechs Wochen. -/
theorem frage_ooe_strafe_leitung :
    strafrahmen .ooe ⟨2026, 3, 2⟩ .ohneBewilligung false = some (.rahmen ⟨220000, some 6, false⟩) := by
  decide

/-- **Frage:** Wird in der Steiermark eine leicht fahrlässige Verletzung des § 3 bestraft?
    **Antwort:** Nein: § 22 Abs 1 verlangt Vorsatz oder grobe Fahrlässigkeit. -/
theorem frage_stmk_schuld : verschuldenReicht .stmk ⟨2026, 3, 2⟩ .leichteFahrlaessigkeit = some false := by decide

/-- **Frage:** Ich habe den Entschädigungsbescheid nach dem Bundesgesetz am 2. März 2026 bekommen, die Enteignung aber
    noch bekämpft; dieses Verfahren war am 1. Juli 2026 beendet. Ist meine Anrufung des Landesgerichts am 3. August 2026
    verspätet?
    **Antwort:** Nein. Nach der Rechtsprechung des Obersten Gerichtshofs beginnen die drei Monate erst mit dem Ende des
    Enteignungsverfahrens. -/
theorem frage_anrufung :
    anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 7, 1⟩) ⟨2026, 8, 3⟩ = some .ja := by
  decide

end AustrianLawLean.Fragen.Starkstromwege
