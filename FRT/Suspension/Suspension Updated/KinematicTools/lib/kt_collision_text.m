function pairs = kt_collision_text(cc, prefix)
%KT_COLLISION_TEXT Egyedi ütközési párok listája emberi olvasható formában.
%   cc     : kt_collision_check visszatérési struktúrája
%   prefix : opcionális előtag (pl. 'Bal', 'Első-Jobb')
%   pairs  : cell array of char (üres, ha nincs ütközés)

    if nargin < 2, prefix = ''; end
    pairs = {};
    if isempty(cc), return; end
    for i = 1:numel(cc)
        if isfield(cc, 'pairs') && ~isempty(cc(i).pairs)
            for k = 1:numel(cc(i).pairs)
                if isempty(prefix)
                    pairs{end+1} = cc(i).pairs{k}; %#ok<AGROW>
                else
                    pairs{end+1} = sprintf('[%s] %s', prefix, cc(i).pairs{k}); %#ok<AGROW>
                end
            end
        end
    end
end
