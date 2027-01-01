import AustrianLawLean.KontRegDV.Datenuebermittlung
import AustrianLawLean.KontRegDV.Auskunft

/-!
# Fragen: Kontenregister in Österreich

Beispielfragen an die Module zur Kontenregister-Durchführungsverordnung. Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kontenregisterverordnung

open AustrianLawLean.KontRegDV.Datenuebermittlung
open AustrianLawLean.KontRegDV.Auskunft

/-- **Frage:** Sie sind in Österreich Miteigentümer und Ihrer Miteigentumsgemeinschaft gehört ein Gemeinschaftskonto, an dem Ihr
    Anteil genau ein Viertel ist. Meldet die Bank Sie als wirtschaftlichen Eigentümer an das Kontenregister? **Antwort:** Nein, nicht
    als wirtschaftlichen Eigentümer, denn dafür braucht es mehr als 25 % (§ 3 Abs 2 KontReg-DV). -/
theorem frage_viertel_miteigentum :
    eigentuemerMeldung ⟨2027, 1, 4⟩ .miteigentumsgemeinschaft 1 4 = some .nichtMelden := by decide

/-- **Frage:** Ihr Anwalt in Österreich verwahrt Ihr Geld auf seinem Sammelanderkonto. Muss die Bank Ihren Namen an das Kontenregister
    übermitteln, weil Sie Treugeber sind? **Antwort:** Nein, bei Sammelanderkonten der Rechtsanwälte, Notare und Wirtschaftstreuhänder
    müssen Treugeber nicht gemeldet werden (§ 3 Abs 3 KontReg-DV). -/
theorem frage_sammelanderkonto :
    treugeberMeldung ⟨2027, 1, 4⟩ .sammelanderkonto = .nichtNoetig := by decide

/-- **Frage:** Ein Treuhänder in Österreich eröffnet 2027 ein eigenes Anderkonto nur für Ihr Geld, das nicht zu einem Nachlass, einer
    Pflegschaft oder einer Insolvenz gehört und kein Sammelkonto ist. Wird Ihr Name als Treugeber übermittelt? **Antwort:** Ja, bei
    neu angelegten Anderkonten sind die Namen aller Treugeber zu übermitteln (§ 3 Abs 3 KontReg-DV). -/
theorem frage_einzelanderkonto :
    treugeberMeldung ⟨2027, 1, 4⟩ .sonstiges = .zuUebermitteln := by decide

/-- **Frage:** Sie eröffnen im November 2027 ein Konto in Österreich. Hat die Bank mit der Meldung an das Kontenregister bis 25. Dezember
    2027 Zeit? **Antwort:** Ja, und sogar bis 27. Dezember 2027, weil der 25. ein Samstag und Feiertag und der 26. ein Sonntag ist
    (§ 3 Abs 6 Z 3 KontReg-DV). -/
theorem frage_konto_november :
    folgeuebermittlungAm 2027 11 = some ⟨2027, 12, 27⟩ := by decide +kernel

/-- **Frage:** Ihre Steuerberaterin in Österreich vertritt Sie in FinanzOnline. Darf sie dort Ihre Daten im Kontenregister selbst
    abfragen? **Antwort:** Nein, Parteienvertreter haben für die Daten Dritter kein Abfragerecht (§ 4 Abs 2 KontReg-DV). -/
theorem frage_steuerberaterin :
    eigeneAbfrage ⟨2027, 1, 4⟩ .parteienvertreter .dritter = .nein := by decide

/-- **Frage:** Sie nehmen in Österreich an FinanzOnline teil. Können Sie dort selbst nachsehen, welche Ihrer Daten im Kontenregister
    stehen? **Antwort:** Ja, die betroffenen Personen erhalten diese Auskunft in FinanzOnline (§ 4 Abs 2 KontReg-DV). -/
theorem frage_eigene_daten :
    eigeneAbfrage ⟨2027, 1, 4⟩ .teilnehmer .eigene = .ja := by decide

end AustrianLawLean.Fragen.Kontenregisterverordnung
