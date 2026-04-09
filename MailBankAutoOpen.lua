-- MailBankAutoOpen
-- Automatically opens the MailBank window when the in-game mailbox is opened.

local frame = CreateFrame("Frame")
frame:RegisterEvent("MAIL_SHOW")
frame:SetScript("OnEvent", function(self, event)
    if event == "MAIL_SHOW" then
        -- Small delay lets MailBank's own MAIL_SHOW handler run first
        -- (it initializes and then hides the frame; we show it after)
        C_Timer.After(0.1, function()
            if SlashCmdList["MAILBANK"] then
                SlashCmdList["MAILBANK"]("")
            end
        end)
    end
end)
